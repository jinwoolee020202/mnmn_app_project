import 'package:flutter/material.dart';

import '../../app/router/route_names.dart';
import '../../app/theme/app_colors.dart';
import '../../core/enums/user_role.dart';
import '../../core/widgets/empty_view.dart';
import '../../data/models/app_user.dart';

const _mockUser = AppUser(
  id: 'u1',
  name: '홍길동',
  email: 'hong@example.com',
  role: UserRole.student,
);

class MyPageScreen extends StatelessWidget {
  const MyPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.primaryLight,
                    child: Icon(Icons.person, color: AppColors.primary, size: 32),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _mockUser.name,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          _mockUser.email,
                          style: const TextStyle(color: AppColors.textSecondary),
                        ),
                        Text(
                          _mockUser.role.label,
                          style: const TextStyle(color: AppColors.primary, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                '신청 내역',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const Expanded(
              child: EmptyView(message: '신청한 봉사활동이 없습니다.'),
            ),
          ],
        ),
      ),
      floatingActionButton: _mockUser.role == UserRole.admin
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.of(context).pushNamed(RouteNames.adminHome);
              },
              icon: const Icon(Icons.admin_panel_settings_outlined),
              label: const Text('관리자 페이지'),
            )
          : null,
    );
  }
}
