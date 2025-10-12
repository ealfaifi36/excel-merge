import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationsScreen extends StatelessWidget {
  final String employeeId;

  NotificationsScreen({required this.employeeId});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('التنبيهات')),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('التنبيهات')
              .where('الموظف_id', isEqualTo: employeeId)
              .orderBy('التاريخ', descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

            final notes = snapshot.data!.docs;

            return ListView(
              children: notes.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                return ListTile(
                  leading: Icon(Icons.notifications),
                  title: Text(data['الرسالة']),
                  subtitle: Text('تاريخ: ${data['التاريخ']}'),
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }
}