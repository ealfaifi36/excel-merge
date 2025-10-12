import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserRolesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('إدارة صلاحيات المستخدمين')),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('المستخدمون').snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

            final users = snapshot.data!.docs;

            return ListView(
              children: users.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                return ListTile(
                  title: Text(data['الاسم'] ?? doc.id),
                  subtitle: Text('الصلاحية الحالية: ${data['الصلاحية']}'),
                  trailing: DropdownButton<String>(
                    value: data['الصلاحية'],
                    items: ['موظف', 'مدير', 'مشرف نظام'].map((role) {
                      return DropdownMenuItem(value: role, child: Text(role));
                    }).toList(),
                    onChanged: (newRole) {
                      FirebaseFirestore.instance.collection('المستخدمون').doc(doc.id).update({
                        'الصلاحية': newRole,
                      });
                    },
                  ),
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }
}