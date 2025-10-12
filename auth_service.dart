import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  Future<String?> getUserRole(String email) async {
    final doc = await FirebaseFirestore.instance.collection('المستخدمون').doc(email).get();
    return doc.data()?['الصلاحية'];
  }

  Future<bool> isUserActive(String email) async {
    final doc = await FirebaseFirestore.instance.collection('المستخدمون').doc(email).get();
    return doc.data()?['مفعل'] ?? false;
  }
}