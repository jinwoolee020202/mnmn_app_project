enum ActivityType {
  environment,
  education,
  welfare,
  culture,
  administration;

  String get label {
    switch (this) {
      case ActivityType.environment:
        return '환경';
      case ActivityType.education:
        return '교육';
      case ActivityType.welfare:
        return '복지';
      case ActivityType.culture:
        return '문화';
      case ActivityType.administration:
        return '행정';
    }
  }
}
