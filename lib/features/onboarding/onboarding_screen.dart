import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/app_config.dart';
import 'onboarding_profile.dart';
import 'onboarding_repository.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.config,
    required this.userId,
  });

  final AppConfig config;
  final String userId;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _repository = OnboardingRepository();
  final _formKey = GlobalKey<FormState>();
  final _customFocusBlockController = TextEditingController();
  final _reminderStartController = TextEditingController(text: '2');
  final _reminderEndController = TextEditingController(text: '2');
  final _customSnoozeController = TextEditingController();

  String _userCategory = 'Student';
  final Set<String> _struggles = {'Time blindness'};
  String _focusNeeds = 'Prefer not to say';
  String _planningStyle = 'Approve before add';
  String _calendarBehavior = 'Ask every time';
  String _focusBlock = '30';
  String _pomodoroPreference = 'Ask';
  String _snoozeOption = '5 min';
  bool _moodTracking = true;
  String _tonePreference = 'Mood-adaptive';
  String _workPreference = 'Morning';
  TimeOfDay? _wakeTime;
  TimeOfDay? _sleepTime;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _customFocusBlockController.dispose();
    _reminderStartController.dispose();
    _reminderEndController.dispose();
    _customSnoozeController.dispose();
    super.dispose();
  }

  Future<void> _pickTime({
    required bool isWakeTime,
  }) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        if (isWakeTime) {
          _wakeTime = picked;
        } else {
          _sleepTime = picked;
        }
      });
    }
  }

  Future<void> _save() async {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) {
      return;
    }

    if (_wakeTime == null || _sleepTime == null) {
      setState(() => _error = 'Please add wake and sleep time before continuing.');
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final focusBlockMinutes = _focusBlock == 'custom'
          ? int.parse(_customFocusBlockController.text)
          : int.parse(_focusBlock);

      final profile = OnboardingProfile(
        userCategory: _userCategory,
        struggles: _struggles.toList(),
        focusNeeds: _focusNeeds,
        planningStyle: _planningStyle,
        calendarBehavior: _calendarBehavior,
        defaultFocusBlockMinutes: focusBlockMinutes,
        pomodoroPreference: _pomodoroPreference,
        reminderBeforeStartMinutes: int.parse(_reminderStartController.text),
        reminderBeforeEndMinutes: int.parse(_reminderEndController.text),
        snoozeOption: _snoozeOption,
        customSnoozeMinutes: _snoozeOption == 'custom'
            ? int.tryParse(_customSnoozeController.text)
            : null,
        moodTracking: _moodTracking,
        tonePreference: _tonePreference,
        workPreference: _workPreference,
        wakeTime: _formatTime(_wakeTime!),
        sleepTime: _formatTime(_sleepTime!),
      );

      await _repository.save(userId: widget.userId, profile: profile);

      if (mounted) {
        context.go('/dashboard');
      }
    } catch (error) {
      setState(() => _error = error.toString());
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text('${widget.config.appName} setup')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Let’s shape your planning flow.',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Everything here can be edited later from settings.',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              _sectionCard(
                context,
                title: '1. User category',
                child: _dropdown(
                  value: _userCategory,
                  items: const [
                    'Student',
                    'Working professional',
                    'Business founder',
                    'Homemaker',
                    'Exploring',
                  ],
                  onChanged: (value) => setState(() => _userCategory = value!),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '2. Main struggles',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    'Time blindness',
                    'Priority confusion',
                    'Choice paralysis',
                    'Procrastination',
                    'Starting tasks',
                    'Finishing tasks',
                  ].map((item) {
                    return FilterChip(
                      label: Text(item),
                      selected: _struggles.contains(item),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _struggles.add(item);
                          } else if (_struggles.length > 1) {
                            _struggles.remove(item);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '3. Focus needs',
                subtitle:
                    'Buddie is not a medical or diagnostic app. This is optional and only used to personalize planning.',
                child: _dropdown(
                  value: _focusNeeds,
                  items: const [
                    'ADHD',
                    'Autism',
                    'Neurodivergent',
                    'Bipolar',
                    'Prefer not to say',
                    'None',
                  ],
                  onChanged: (value) => setState(() => _focusNeeds = value!),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '4. Planning style',
                child: _dropdown(
                  value: _planningStyle,
                  items: const ['Auto', 'Approve before add', 'Suggest only'],
                  onChanged: (value) => setState(() => _planningStyle = value!),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '5. Calendar behavior',
                child: _dropdown(
                  value: _calendarBehavior,
                  items: const ['Auto add', 'Ask every time'],
                  onChanged: (value) => setState(() => _calendarBehavior = value!),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '6. Default focus block',
                child: Column(
                  children: [
                    _dropdown(
                      value: _focusBlock,
                      items: const ['15', '25', '30', '45', 'custom'],
                      onChanged: (value) => setState(() => _focusBlock = value!),
                    ),
                    if (_focusBlock == 'custom') ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _customFocusBlockController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Custom focus block (minutes)',
                        ),
                        validator: (value) {
                          if (_focusBlock != 'custom') {
                            return null;
                          }
                          final parsed = int.tryParse(value ?? '');
                          if (parsed == null || parsed < 10 || parsed > 120) {
                            return 'Use a value between 10 and 120.';
                          }
                          return null;
                        },
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '7. Pomodoro',
                child: _dropdown(
                  value: _pomodoroPreference,
                  items: const ['Yes', 'No', 'Ask'],
                  onChanged: (value) =>
                      setState(() => _pomodoroPreference = value!),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '8. Reminder timing',
                child: Column(
                  children: [
                    TextFormField(
                      controller: _reminderStartController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Minutes before checkpoint start',
                      ),
                      validator: _validateMinutes,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _reminderEndController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Minutes before checkpoint end',
                      ),
                      validator: _validateMinutes,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '9. Snooze options',
                child: Column(
                  children: [
                    _dropdown(
                      value: _snoozeOption,
                      items: const ['5 min', '10 min', 'custom'],
                      onChanged: (value) => setState(() => _snoozeOption = value!),
                    ),
                    if (_snoozeOption == 'custom') ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _customSnoozeController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Custom snooze (minutes)',
                        ),
                        validator: (value) {
                          if (_snoozeOption != 'custom') {
                            return null;
                          }
                          final parsed = int.tryParse(value ?? '');
                          if (parsed == null || parsed < 1 || parsed > 60) {
                            return 'Use a value between 1 and 60.';
                          }
                          return null;
                        },
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '10. Mood tracking',
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Enable mood check-ins'),
                  value: _moodTracking,
                  onChanged: (value) => setState(() => _moodTracking = value),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '11. Tone',
                child: _dropdown(
                  value: _tonePreference,
                  items: const ['Gentle', 'Balanced', 'Direct', 'Mood-adaptive'],
                  onChanged: (value) => setState(() => _tonePreference = value!),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '12. Work preference',
                child: _dropdown(
                  value: _workPreference,
                  items: const ['Morning', 'Afternoon', 'Evening', 'Night'],
                  onChanged: (value) => setState(() => _workPreference = value!),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '13. Wake time',
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(_wakeTime == null
                      ? 'Choose wake time'
                      : _wakeTime!.format(context)),
                  trailing: const Icon(Icons.alarm_rounded),
                  onTap: () => _pickTime(isWakeTime: true),
                ),
              ),
              const SizedBox(height: 12),
              _sectionCard(
                context,
                title: '14. Sleep time',
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(_sleepTime == null
                      ? 'Choose sleep time'
                      : _sleepTime!.format(context)),
                  trailing: const Icon(Icons.nightlight_round),
                  onTap: () => _pickTime(isWakeTime: false),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 16),
                Text(
                  _error!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saving ? null : _save,
                child: Text(_saving ? 'Saving...' : 'Finish setup'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard(
    BuildContext context, {
    required String title,
    String? subtitle,
    required Widget child,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(subtitle),
            ],
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _dropdown({
    required String value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      items: items
          .map((item) => DropdownMenuItem(value: item, child: Text(item)))
          .toList(),
      onChanged: onChanged,
    );
  }

  String? _validateMinutes(String? value) {
    final parsed = int.tryParse(value ?? '');
    if (parsed == null || parsed < 0 || parsed > 60) {
      return 'Use a value between 0 and 60.';
    }
    return null;
  }
}
