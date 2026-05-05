class FeatureLabels {
  final String taskBreakdown;
  final String calendarPlanning;
  final String checkInPopup;
  final String replanning;
  final String weeklyReview;
  final String moodCheckIn;

  const FeatureLabels({
    required this.taskBreakdown,
    required this.calendarPlanning,
    required this.checkInPopup,
    required this.replanning,
    required this.weeklyReview,
    required this.moodCheckIn,
  });
}

class AppConfig {
  final String appName;
  final FeatureLabels featureLabels;
  final Map<String, String> themeLabels;
  final Map<String, String> microcopy;

  const AppConfig({
    required this.appName,
    required this.featureLabels,
    required this.themeLabels,
    required this.microcopy,
  });

  static const AppConfig defaults = AppConfig(
    appName: 'Buddie',
    featureLabels: FeatureLabels(
      taskBreakdown: 'Break it Down',
      calendarPlanning: 'Plan My Day',
      checkInPopup: 'Buddy Nudge',
      replanning: 'Fix My Plan',
      weeklyReview: 'Week Reflection',
      moodCheckIn: 'How am I feeling?',
    ),
    themeLabels: {
      'light': 'Bright Focus',
      'dark': 'Calm Night',
      'high_contrast': 'High Contrast',
    },
    microcopy: {
      'dashboard_whats_next': "What's next?",
      'need_more_time': 'Need more time?',
      'lets_adjust': "Let's adjust this.",
    },
  );
}
