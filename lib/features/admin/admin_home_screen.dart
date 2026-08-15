import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../core/enums/application_status.dart';
import '../../core/widgets/empty_view.dart';
import '../../data/mock/mock_activities.dart';
import '../../data/models/activity_application.dart';

final List<ActivityApplication> _mockApplications = [
  ActivityApplication(
    id: 'app1',
    activityId: mockActivities.first.id,
    userId: 'u1',
    status: ApplicationStatus.pending,
    appliedAt: DateTime(2026, 8, 10),
  ),
];

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('관리자 홈')),
      body: _mockApplications.isEmpty
          ? const EmptyView(message: '신청 내역이 없습니다.')
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _mockApplications.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final application = _mockApplications[index];
                final activity = mockActivities.firstWhere(
                  (a) => a.id == application.activityId,
                );
                return Card(
                  child: ListTile(
                    title: Text(activity.title),
                    subtitle: Text('신청자: ${application.userId}'),
                    trailing: Text(
                      application.status.label,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
