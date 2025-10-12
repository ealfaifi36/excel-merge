import 'package:flutter/material.dart';

class EmployeeHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('الصفحة الرئيسية للموظف')),
        body: Center(child: Text('مرحبًا بك في نظام الإجازات')),
      ),
    );
  }
}