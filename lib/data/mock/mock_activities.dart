import '../../core/enums/activity_type.dart';
import '../models/activity.dart';

final List<Activity> mockActivities = [
  Activity(
    id: 'a1',
    title: '동네 하천 정화 활동',
    description: '지역 하천 주변 쓰레기를 줍고 환경을 정화하는 활동입니다.',
    type: ActivityType.environment,
    location: '서울시 마포구',
    date: DateTime(2026, 8, 20),
    capacity: 20,
    applicantCount: 12,
  ),
  Activity(
    id: 'a2',
    title: '초등학생 방과후 학습 멘토링',
    description: '지역 아동센터에서 초등학생 학습을 돕는 멘토링 활동입니다.',
    type: ActivityType.education,
    location: '서울시 강서구',
    date: DateTime(2026, 8, 25),
    capacity: 10,
    applicantCount: 10,
  ),
  Activity(
    id: 'a3',
    title: '독거노인 반찬 배달 봉사',
    description: '독거노인 가정에 반찬을 배달하고 안부를 확인하는 활동입니다.',
    type: ActivityType.welfare,
    location: '서울시 은평구',
    date: DateTime(2026, 9, 1),
    capacity: 15,
    applicantCount: 6,
  ),
  Activity(
    id: 'a4',
    title: '지역 축제 문화 안내 봉사',
    description: '지역 축제 현장에서 방문객 안내를 돕는 활동입니다.',
    type: ActivityType.culture,
    location: '서울시 종로구',
    date: DateTime(2026, 9, 5),
    capacity: 30,
    applicantCount: 18,
  ),
];
