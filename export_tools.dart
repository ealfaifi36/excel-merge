import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../services/pdf_service.dart';

class ExportToolsScreen extends StatelessWidget {
  Future<void> exportAllRequests() async {
    final snapshot = await FirebaseFirestore.instance.collection('طلبات_الإجازة').get();
    final data = snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
    await exportLeaveRequestsToPDF(data);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('أدوات التصدير')),
        body: Center(
          child: ElevatedButton(
            onPressed: exportAllRequests,
            child: Text('📄 تصدير جميع الطلبات إلى PDF'),
          ),
        ),
      ),
    );
  }
}