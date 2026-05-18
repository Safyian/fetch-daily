enum TimeBlock {
  morning,
  afternoon,
  evening;

  static TimeBlock current() {
    final hour = DateTime.now().hour;
    if (hour < 12) return TimeBlock.morning;
    if (hour < 17) return TimeBlock.afternoon;
    return TimeBlock.evening;
  }

  static TimeBlock fromNow() => current();

  String get label => switch (this) {
        TimeBlock.morning => 'Morning',
        TimeBlock.afternoon => 'Afternoon',
        TimeBlock.evening => 'Evening',
      };

  String get greeting => switch (this) {
        TimeBlock.morning => 'Good morning',
        TimeBlock.afternoon => 'Good afternoon',
        TimeBlock.evening => 'Good evening',
      };
}
