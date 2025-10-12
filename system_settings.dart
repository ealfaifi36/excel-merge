import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SystemSettingsScreen extends StatefulWidget {
  @override
  _SystemSettingsScreenState createState() => _SystemSettingsScreenState();
}

class _SystemSettingsScreenState extends State<SystemSettingsScreen> {
  final settingsRef = FirebaseFirestore.instance.collection('الإعدادات').doc('عام');
  final controller = TextEditingController();

  void saveSetting() {
    settingsRef.set({'رسالة_ترحيب': controller.text});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم الحفظ')));
  }

  @override
  void initState() {
    super.initState();
    settingsRef.get().then((doc) {
      if (doc.exists) controller.text = doc.data()?['رسالة_ترحيب'] ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('إعدادات النظام')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(controller: controller, decoration: InputDecoration(labelText: 'رسالة ترحيب')),
              SizedBox(height: 20),
              ElevatedButton(onPressed: saveSetting, child: Text('حفظ')),
            ],
          ),
        ),
      ),
    );
  }
}