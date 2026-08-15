import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../data/models/activity.dart';
import 'widgets/volunteer_apply_button.dart';

class VolunteerDetailScreen extends StatelessWidget {
  const VolunteerDetailScreen({super.key, required this.activity});

  final Activity activity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('봉사활동 상세')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              activity.type.label,
              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              activity.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _InfoRow(icon: Icons.place_outlined, text: activity.location),
            _InfoRow(
              icon: Icons.event_outlined,
              text: '${activity.date.year}.${activity.date.month}.${activity.date.day}',
            ),
            _InfoRow(
              icon: Icons.groups_outlined,
              text: '${activity.applicantCount}/${activity.capacity}명',
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Text(activity.description),
            const Spacer(),
            VolunteerApplyButton(activity: activity),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
