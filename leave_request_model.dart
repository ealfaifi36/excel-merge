class LeaveRequestModel {
  final String employeeId;
  final String date;
  final int days;
  final String reason;
  final String status;

  LeaveRequestModel({
    required this.employeeId,
    required this.date,
    required this.days,
    required this.reason,
    required this.status,
  });

  factory LeaveRequestModel.fromMap(Map<String, dynamic> data) {
    return LeaveRequestModel(
      employeeId: data['الموظف_id'],
      date: data['تاريخ_الإجازة'],
      days: data['عدد_الأيام'],
      reason: data['السبب'],
      status: data['الحالة'],
    );
  }
}