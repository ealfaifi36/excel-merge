class UserModel {
  final String email;
  final String role;
  final bool isActive;

  UserModel({required this.email, required this.role, required this.isActive});

  factory UserModel.fromMap(Map<String, dynamic> data) {
    return UserModel(
      email: data['البريد_الإلكتروني'],
      role: data['الصلاحية'],
      isActive: data['مفعل'] ?? true,
    );
  }
}