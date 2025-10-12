import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FilteredRequestsScreen extends StatefulWidget {
  @override
  _FilteredRequestsScreenState createState() => _FilteredRequestsScreenState();
}

class _FilteredRequestsScreenState extends State<FilteredRequestsScreen> {
  String employeeId = '';
  DateTime? fromDate;
  DateTime? toDate;

  List<QueryDocumentSnapshot> filtered = [];

  void filterRequests() async {
    if (fromDate == null || toDate == null) return;

    final snapshot = await FirebaseFirestore.instance
        .collection('طلبات_الإجازة')
        .where('الموظف_id', isEqualTo: employeeId)
        .get();

    final results = snapshot.docs.where((doc) {
      final date = DateTime.parse(doc['تاريخ_الإجازة']);
      return date.isAfter(fromDate!.subtract(Duration(days: 1))) &&
             date.isBefore(toDate!.add(Duration(days: 1)));
    }).toList();

    setState(() => filtered = results);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('تصفية الطلبات')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(labelText: 'رقم الموظف'),
                onChanged: (val) => employeeId = val,
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2035),
                          locale: const Locale('ar'),
                        );
                        if (picked != null) setState(() => fromDate = picked);
                      },
                      child: Text(fromDate == null ? 'من تاريخ' : fromDate!.toLocal().toString().substring(0, 10)),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2035),
                          locale: const Locale('ar'),
                        );
                        if (picked != null) setState(() => toDate = picked);
                      },
                      child: Text(toDate == null ? 'إلى تاريخ' : toDate!.toLocal().toString().substring(0, 10)),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: filterRequests,
                child: Text('تصفية'),
              ),
              Expanded(
                child: ListView(
                  children: filtered.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return ListTile(
                      title: Text('${data['اسم_الموظف']} - ${data['تاريخ_الإجازة']}'),
                      subtitle: Text('الأيام: ${data['عدد_الأيام']} - الحالة: ${data['الحالة']}'),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}