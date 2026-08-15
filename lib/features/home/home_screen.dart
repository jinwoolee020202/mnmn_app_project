import 'package:flutter/material.dart';

import '../../core/widgets/custom_bottom_nav_bar.dart';
import '../../core/widgets/empty_view.dart';
import '../../data/mock/mock_activities.dart';
import '../mypage/mypage_screen.dart';
import 'widgets/activity_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _ActivityListView(),
      const MyPageScreen(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('많은나눔')),
      body: pages[_currentIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class _ActivityListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (mockActivities.isEmpty) {
      return const EmptyView(message: '등록된 봉사활동이 없습니다.');
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: mockActivities.length,
      itemBuilder: (context, index) {
        return ActivityCard(activity: mockActivities[index]);
      },
    );
  }
}
