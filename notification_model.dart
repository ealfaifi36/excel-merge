class NotificationModel {
  final String id;
  final String employeeId;
  final String type;
  final String message;
  final String date;

  NotificationModel({
    required this.id,
    required this.employeeId,
    required this.type,
    required this.message,
    required this.date,
  });

  factory NotificationModel.fromMap(String id, Map<String, dynamic> data) {
    return NotificationModel(
      id: id,
      employeeId: data['الموظف_id'] ?? '',
      type: data['النوع'] ?? '',
      message: data['الرسالة'] ?? '',
      date: data['التاريخ'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'الموظف_id': employeeId,
      'النوع': type,
      'الرسالة': message,
      'التاريخ': date,
    };
  }
}