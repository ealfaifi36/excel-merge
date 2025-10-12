import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ActivityLogScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('سجل النشاطات')),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('النشاطات').orderBy('التاريخ', descending: true).snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

            final logs = snapshot.data!.docs;

            return ListView.builder(
              itemCount: logs.length,
              itemBuilder: (context, index) {
                final log = logs[index].data() as Map<String, dynamic>;
                return ListTile(
                  leading: Icon(Icons.history),
                  title: Text(log['الوصف']),
                  subtitle: Text('المستخدم: ${log['المستخدم_id']} - ${log['التاريخ']}'),
                );
              },
            );
          },
        ),
      ),
    );
  }
}