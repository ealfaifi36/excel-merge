import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DepartmentManagementScreen extends StatefulWidget {
  @override
  _DepartmentManagementScreenState createState() => _DepartmentManagementScreenState();
}

class _DepartmentManagementScreenState extends State<DepartmentManagementScreen> {
  final nameController = TextEditingController();

  void addDepartment() {
    final name = nameController.text.trim();
    if (name.isEmpty) return;

    FirebaseFirestore.instance.collection('الأقسام').add({'الاسم': name});
    nameController.clear();
  }

  void deleteDepartment(String id) {
    FirebaseFirestore.instance.collection('الأقسام').doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('إدارة الأقسام')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(child: TextField(controller: nameController, decoration: InputDecoration(labelText: 'اسم القسم'))),
                  ElevatedButton(onPressed: addDepartment, child: Text('إضافة')),
                ],
              ),
            ),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('الأقسام').snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

                  final departments = snapshot.data!.docs;

                  return ListView(
                    children: departments.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;
                      return ListTile(
                        title: Text(data['الاسم']),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteDepartment(doc.id),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}