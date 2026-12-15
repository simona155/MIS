class Exam {
  final String subjectName;

  final DateTime dateTime;

  final List<String> rooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  bool isPassed({DateTime? referenceDate}) {
    final now = referenceDate ?? DateTime.now();
    return dateTime.isBefore(now);
  }

  String get formattedDate {
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    final year = dateTime.year.toString();
    return '$day.$month.$year';
  }

  String get formattedTime {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String get formattedRooms => rooms.join(', ');

  String remainingTimeText({DateTime? referenceDate}) {
    final now = referenceDate ?? DateTime.now();
    final difference = dateTime.difference(now);

    if (difference.isNegative) {
      final elapsed = now.difference(dateTime);
      final days = elapsed.inDays;
      final hours = elapsed.inHours % 24;
      return 'Поминат пред $days дена, $hours часа';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;
    return '$days дена, $hours часа';
  }
}
