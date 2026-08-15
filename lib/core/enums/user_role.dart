enum UserRole {
  student,
  admin;

  String get label {
    switch (this) {
      case UserRole.student:
        return '학생';
      case UserRole.admin:
        return '관리자';
    }
  }
}
