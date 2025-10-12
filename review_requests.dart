import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewRequestsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('مراجعة طلبات الإجازة')),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('طلبات_الإجازة')
              .where('الحالة', isEqualTo: 'قيد المراجعة')
              .orderBy('تاريخ_الطلب', descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

            final requests = snapshot.data!.docs;

            return ListView.builder(
              itemCount: requests.length,
              itemBuilder: (context, index) {
                final data = requests[index].data() as Map<String, dynamic>;
                final docId = requests[index].id;

                return Card(
                  child: ListTile(
                    title: Text('${data['اسم_الموظف']} - ${data['تاريخ_الإجازة']}'),
                    subtitle: Text('الأيام: ${data['عدد_الأيام']} - السبب: ${data['السبب']}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.check, color: Colors.green),
                          onPressed: () {
                            FirebaseFirestore.instance.collection('طلبات_الإجازة').doc(docId).update({
                              'الحالة': 'مقبولة',
                            });
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.close, color: Colors.red),
                          onPressed: () {
                            FirebaseFirestore.instance.collection('طلبات_الإجازة').doc(docId).update({
                              'الحالة': 'مرفوضة',
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}