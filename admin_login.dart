import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'admin_panel.dart';

class AdminLoginScreen extends StatefulWidget {
  @override
  _AdminLoginScreenState createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void loginAsAdmin() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    final snapshot = await FirebaseFirestore.instance
        .collection('المستخدمون')
        .doc(email)
        .get();

    if (!snapshot.exists || snapshot.data()?['الصلاحية'] != 'مشرف نظام') {
      showError('ليست لديك صلاحية مشرف النظام');
      return;
    }

    if (password != 'admin123') {
      showError('كلمة المرور غير صحيحة');
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => AdminPanel()),
    );
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('تسجيل دخول مشرف النظام')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(controller: emailController, decoration: InputDecoration(labelText: 'البريد الإلكتروني')),
              TextField(controller: passwordController, obscureText: true, decoration: InputDecoration(labelText: 'كلمة المرور')),
              SizedBox(height: 20),
              ElevatedButton(onPressed: loginAsAdmin, child: Text('دخول')),
            ],
          ),
        ),
      ),
    );
  }
}