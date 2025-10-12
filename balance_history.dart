import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BalanceHistoryScreen extends StatelessWidget {
  final String employeeId;

  BalanceHistoryScreen({required this.employeeId});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('سجل إضافات الرصيد')),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('إضافات_الرصيد')
              .where('الموظف_id', isEqualTo: employeeId)
              .orderBy('تاريخ_الإضافة', descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

            final records = snapshot.data!.docs;

            return ListView(
              children: records.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                return ListTile(
                  title: Text('➕ ${data['عدد_الأيام']} يوم'),
                  subtitle: Text('السبب: ${data['السبب']}'),
                  trailing: Text('📅 ${data['تاريخ_الإضافة']}'),
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }
}