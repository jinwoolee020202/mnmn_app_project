import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // 배경 · 서페이스
  static const Color background = Color(0xFFF8F9FF);
  static const Color surface = Color(0xFFF9F9FF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFF1F2F6);

  // 포인트 컬러
  static const Color primary = Color(0xFFFF9F43);
  static const Color primaryFaint = Color(0x1AFF9F43); // 마이페이지 활동 아이콘 배경 (primary 10%)
  static const Color secondary = Color(0xFFFFDCC2); // 홈 퀵액션 카드 배경
  static const Color logoBackground = Color(0xFFE6EEFF); // 로그인 로고 원 배경
  static const Color statCardBackground = Color(0xFFEFF3FF); // 마이페이지 통계 카드 배경
  static const Color primaryTextDeep = Color(0xFF8F4E00); // FAB 라벨, 뱃지, 관리자 화면 헤딩
  static const Color primaryText = Color(0xFF6D3A00); // 로고, 버튼 텍스트
  static const Color accentText = Color(0xFF2E1500); // 홈 퀵액션 카드 제목

  // 텍스트
  static const Color heading = Color(0xFF131C29);
  static const Color body = Color(0xFF544437);
  static const Color bodyAlt = Color(0xFF534438);
  static const Color placeholder = Color(0xFFD8C2B3); // 인풋 placeholder, 체크박스 테두리, 구분점

  // 정보 · 상태
  static const Color info = Color(0xFFDAE3F5);
  static const Color danger = Color(0xFFBA1A1A);
  static const Color success = Color(0xFF195200);

  // 하이라이트 (마이페이지 마일리지 배너)
  static const Color highlightBackground = Color(0xFFFDD73B);
  static const Color highlightText = Color(0xFF715D00);
}
