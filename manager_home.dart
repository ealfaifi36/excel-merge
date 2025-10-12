import 'package:flutter/material.dart';

class ManagerHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('لوحة المدير')),
        body: Center(child: Text('مرحبًا بك يا مدير')),
      ),
    );
  }
}