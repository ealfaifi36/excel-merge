import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'employee/employee_home.dart';
import 'manager/manager_home.dart';
import 'admin/admin_panel.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    final doc = await FirebaseFirestore.instance.collection('المستخدمون').doc(email).get();

    if (!doc.exists) {
      showError('المستخدم غير موجود');
      return;
    }

    final data = doc.data()!;
    if (data['مفعل'] == false) {
      showError('تم تعطيل هذا الحساب');
      return;
    }

    if (password != 'admin123') {
      showError('كلمة المرور غير صحيحة');
      return;
    }

    final role = data['الصلاحية'];
    if (role == 'موظف') {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => EmployeeHome()));
    } else if (role == 'مدير') {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ManagerHome()));
    } else if (role == 'مشرف نظام') {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => AdminPanel()));
    } else {
      showError('صلاحية غير معروفة');
    }
  }

  void showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('تسجيل الدخول')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'البريد الإلكتروني'),
              ),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: 'كلمة المرور'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: login,
                child: Text('دخول'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}