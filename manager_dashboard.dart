import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManagerDashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('لوحة المدير')),
        body: FutureBuilder<QuerySnapshot>(
          future: FirebaseFirestore.instance.collection('طلبات_الإجازة').get(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

            final all = snapshot.data!.docs;
            final accepted = all.where((d) => d['الحالة'] == 'مقبولة').length;
            final pending = all.where((d) => d['الحالة'] == 'قيد المراجعة').length;
            final rejected = all.where((d) => d['الحالة'] == 'مرفوضة').length;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  DashboardTile(label: 'الطلبات المقبولة', count: accepted, color: Colors.green),
                  DashboardTile(label: 'قيد المراجعة', count: pending, color: Colors.orange),
                  DashboardTile(label: 'الطلبات المرفوضة', count: rejected, color: Colors.red),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class DashboardTile extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  DashboardTile({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withOpacity(0.1),
      child: ListTile(
        title: Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text('$count', style: TextStyle(fontSize: 20, color: color)),
      ),
    );
  }
}