import '../../core/enums/application_status.dart';

class ActivityApplication {
  const ActivityApplication({
    required this.id,
    required this.activityId,
    required this.userId,
    required this.status,
    required this.appliedAt,
  });

  final String id;
  final String activityId;
  final String userId;
  final ApplicationStatus status;
  final DateTime appliedAt;
}
