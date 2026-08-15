enum ApplicationStatus {
  pending,
  approved,
  rejected,
  completed;

  String get label {
    switch (this) {
      case ApplicationStatus.pending:
        return '대기중';
      case ApplicationStatus.approved:
        return '승인됨';
      case ApplicationStatus.rejected:
        return '거절됨';
      case ApplicationStatus.completed:
        return '완료';
    }
  }
}
