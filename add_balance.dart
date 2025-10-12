import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddBalanceScreen extends StatefulWidget {
  final String employeeId;
  final String employeeName;

  AddBalanceScreen({required this.employeeId, required this.employeeName});

  @override
  _AddBalanceScreenState createState() => _AddBalanceScreenState();
}

class _AddBalanceScreenState extends State<AddBalanceScreen> {
  final daysController = TextEditingController();
  final reasonController = TextEditingController();
  DateTime? selectedDate;

  void submitBalance() async {
    final days = int.tryParse(daysController.text);
    if (days == null || selectedDate == null) return;

    final dateStr = selectedDate!.toIso8601String().substring(0, 10);

    await FirebaseFirestore.instance.collection('إضافات_الرصيد').add({
      'الموظف_id': widget.employeeId,
      'عدد_الأيام': days,
      'السبب': reasonController.text,
      'تاريخ_الإضافة': dateStr,
      'أضيف_بواسطة': 'مدير النظام',
    });

    await FirebaseFirestore.instance.collection('الموظفون').doc(widget.employeeId).update({
      'الرصيد_المتاح': FieldValue.increment(days),
    });

    await FirebaseFirestore.instance.collection('التنبيهات').add({
      'الموظف_id': widget.employeeId,
      'النوع': 'إضافة',
      'الرسالة': '➕ تم إضافة $days أيام لرصيدك',
      'التاريخ': dateStr,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('إضافة رصيد لـ ${widget.employeeName}')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: daysController,
                decoration: InputDecoration(labelText: 'عدد الأيام'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: reasonController,
                decoration: InputDecoration(labelText: 'سبب الإضافة'),
              ),
              ElevatedButton(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                    locale: const Locale('ar'),
                  );
                  if (picked != null) setState(() => selectedDate = picked);
                },
                child: Text(selectedDate == null ? 'اختيار التاريخ' : 'تاريخ: ${selectedDate!.toLocal().toString().substring(0, 10)}'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: submitBalance,
                child: Text('إضافة الرصيد'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}