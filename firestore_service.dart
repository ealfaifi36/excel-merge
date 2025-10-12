import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 🧑‍💼 المستخدمون
  Future<DocumentSnapshot> getUser(String email) {
    return _db.collection('المستخدمون').doc(email).get();
  }

  Future<void> updateUserRole(String email, String role) {
    return _db.collection('المستخدمون').doc(email).update({'الصلاحية': role});
  }

  Future<void> updateUserStatus(String email, bool isActive) {
    return _db.collection('المستخدمون').doc(email).update({'مفعل': isActive});
  }

  // 🗓️ طلبات الإجازة
  Future<void> submitLeaveRequest(Map<String, dynamic> data) {
    return _db.collection('طلبات_الإجازة').add(data);
  }

  Future<void> updateLeaveStatus(String requestId, String status) {
    return _db.collection('طلبات_الإجازة').doc(requestId).update({'الحالة': status});
  }

  Future<QuerySnapshot> getLeaveRequestsByEmployee(String employeeId) {
    return _db.collection('طلبات_الإجازة')
        .where('الموظف_id', isEqualTo: employeeId)
        .orderBy('تاريخ_الإجازة', descending: true)
        .get();
  }

  // ➕ إضافات الرصيد
  Future<void> addBalance(Map<String, dynamic> data) {
    return _db.collection('إضافات_الرصيد').add(data);
  }

  Future<QuerySnapshot> getBalanceHistory(String employeeId) {
    return _db.collection('إضافات_الرصيد')
        .where('الموظف_id', isEqualTo: employeeId)
        .orderBy('تاريخ_الإضافة', descending: true)
        .get();
  }

  // 🔔 التنبيهات
  Future<void> sendNotification(Map<String, dynamic> data) {
    return _db.collection('التنبيهات').add(data);
  }

  Stream<QuerySnapshot> getNotifications(String employeeId) {
    return _db.collection('التنبيهات')
        .where('الموظف_id', isEqualTo: employeeId)
        .orderBy('التاريخ', descending: true)
        .snapshots();
  }

  // 🏢 الأقسام
  Future<void> addDepartment(String name) {
    return _db.collection('الأقسام').add({'الاسم': name});
  }

  Future<void> deleteDepartment(String id) {
    return _db.collection('الأقسام').doc(id).delete();
  }

  Stream<QuerySnapshot> getDepartments() {
    return _db.collection('الأقسام').snapshots();
  }

  // ⚙️ إعدادات النظام
  Future<DocumentSnapshot> getSystemSettings() {
    return _db.collection('الإعدادات').doc('عام').get();
  }

  Future<void> updateSystemSettings(Map<String, dynamic> data) {
    return _db.collection('الإعدادات').doc('عام').set(data);
  }

  // 📄 سجل النشاطات
  Future<void> logActivity(Map<String, dynamic> data) {
    return _db.collection('النشاطات').add(data);
  }

  Stream<QuerySnapshot> getActivityLog() {
    return _db.collection('النشاطات').orderBy('التاريخ', descending: true).snapshots();
  }
}