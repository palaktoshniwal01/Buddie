class OnboardingProfile {
  const OnboardingProfile({
    required this.userCategory,
    required this.struggles,
    required this.focusNeeds,
    required this.planningStyle,
    required this.calendarBehavior,
    required this.defaultFocusBlockMinutes,
    required this.pomodoroPreference,
    required this.reminderBeforeStartMinutes,
    required this.reminderBeforeEndMinutes,
    required this.snoozeOption,
    required this.customSnoozeMinutes,
    required this.moodTracking,
    required this.tonePreference,
    required this.workPreference,
    required this.wakeTime,
    required this.sleepTime,
  });

  final String userCategory;
  final List<String> struggles;
  final String focusNeeds;
  final String planningStyle;
  final String calendarBehavior;
  final int defaultFocusBlockMinutes;
  final String pomodoroPreference;
  final int reminderBeforeStartMinutes;
  final int reminderBeforeEndMinutes;
  final String snoozeOption;
  final int? customSnoozeMinutes;
  final bool moodTracking;
  final String tonePreference;
  final String workPreference;
  final String wakeTime;
  final String sleepTime;

  Map<String, dynamic> toJson() {
    return {
      'user_category': userCategory,
      'struggles': struggles,
      'focus_needs': focusNeeds,
      'planning_style': planningStyle,
      'calendar_behavior': calendarBehavior,
      'default_focus_block_minutes': defaultFocusBlockMinutes,
      'pomodoro_preference': pomodoroPreference,
      'reminder_before_start_minutes': reminderBeforeStartMinutes,
      'reminder_before_end_minutes': reminderBeforeEndMinutes,
      'snooze_option': snoozeOption,
      'custom_snooze_minutes': customSnoozeMinutes,
      'mood_tracking': moodTracking,
      'tone_preference': tonePreference,
      'work_preference': workPreference,
      'wake_time': wakeTime,
      'sleep_time': sleepTime,
      'onboarding_completed': true,
    };
  }
}
