import '../../core/enums/activity_type.dart';

class Activity {
  const Activity({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.location,
    required this.date,
    required this.capacity,
    required this.applicantCount,
  });

  final String id;
  final String title;
  final String description;
  final ActivityType type;
  final String location;
  final DateTime date;
  final int capacity;
  final int applicantCount;

  bool get isFull => applicantCount >= capacity;
}
