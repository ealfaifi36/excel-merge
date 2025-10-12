import 'package:flutter/material.dart';

class AdminPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('لوحة مشرف النظام')),
        body: ListView(
          children: [
            ListTile(title: Text('صلاحيات المستخدمين')),
            ListTile(title: Text('إعدادات النظام')),
            ListTile(title: Text('إدارة الأقسام')),
            ListTile(title: Text('سجل النشاطات')),
            ListTile(title: Text('تصدير التقارير')),
          ],
        ),
      ),
    );
  }
}