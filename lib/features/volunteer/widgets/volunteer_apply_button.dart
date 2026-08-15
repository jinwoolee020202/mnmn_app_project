import 'package:flutter/material.dart';

import '../../../core/widgets/common_button.dart';
import '../../../data/models/activity.dart';

class VolunteerApplyButton extends StatefulWidget {
  const VolunteerApplyButton({super.key, required this.activity});

  final Activity activity;

  @override
  State<VolunteerApplyButton> createState() => _VolunteerApplyButtonState();
}

class _VolunteerApplyButtonState extends State<VolunteerApplyButton> {
  bool _isLoading = false;
  bool _applied = false;

  Future<void> _apply() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _applied = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('신청이 완료되었습니다.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.activity.isFull && !_applied) {
      return const CommonButton(label: '모집 마감', onPressed: null);
    }
    return CommonButton(
      label: _applied ? '신청 완료' : '봉사활동 신청하기',
      isLoading: _isLoading,
      onPressed: _applied ? null : _apply,
    );
  }
}
