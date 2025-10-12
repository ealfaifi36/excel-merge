import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LeaveRequestScreen extends StatefulWidget {
  final String employeeId;
  final String employeeName;

  LeaveRequestScreen({required this.employeeId, required this.employeeName});

  @override
  _LeaveRequestScreenState createState() => _LeaveRequestScreenState();
}

class _LeaveRequestScreenState extends State<LeaveRequestScreen> {
  final daysController = TextEditingController();
  final reasonController = TextEditingController();
  DateTime? selectedDate;

  void submitRequest() async {
    final days = int.tryParse(daysController.text);
    if (days == null || selectedDate == null || reasonController.text.isEmpty) {
      showError('يرجى إدخال جميع البيانات بشكل صحيح');
      return;
    }

    final dateStr = selectedDate!.toIso8601String().substring(0, 10);

    await FirebaseFirestore.instance.collection('طلبات_الإجازة').add({
      'الموظف_id': widget.employeeId,
      'اسم_الموظف': widget.employeeName,
      'عدد_الأيام': days,
      'السبب': reasonController.text,
      'تاريخ_الإجازة': dateStr,
      'الحالة': 'قيد المراجعة',
      'تاريخ_الطلب': DateTime.now().toIso8601String(),
    });

    await FirebaseFirestore.instance.collection('التنبيهات').add({
      'الموظف_id': widget.employeeId,
      'النوع': 'طلب',
      'الرسالة': '📩 تم إرسال طلب إجازة بتاريخ $dateStr',
      'التاريخ': DateTime.now().toIso8601String(),
    });

    showSuccess('تم إرسال الطلب بنجاح');
    Navigator.pop(context);
  }

  void showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  void showSuccess(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.green));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('طلب إجازة تعويضية')),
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
                decoration: InputDecoration(labelText: 'سبب الإجازة'),
              ),
              ElevatedButton(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2035),
                    locale: const Locale('ar'),
                  );
                  if (picked != null) setState(() => selectedDate = picked);
                },
                child: Text(selectedDate == null ? 'اختيار التاريخ' : 'تاريخ: ${selectedDate!.toLocal().toString().substring(0, 10)}'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: submitRequest,
                child: Text('إرسال الطلب'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}