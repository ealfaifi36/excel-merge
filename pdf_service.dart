import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<void> exportLeaveRequestsToPDF(List<Map<String, dynamic>> requests) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      textDirection: pw.TextDirection.rtl,
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('📄 تقرير طلبات الإجازة التعويضية', style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 20),
            ...requests.map((req) => pw.Container(
              margin: pw.EdgeInsets.only(bottom: 10),
              child: pw.Text(
                'الموظف: ${req["الموظف_id"]} | التاريخ: ${req["تاريخ_الإجازة"]} | الأيام: ${req["عدد_الأيام"]} | الحالة: ${req["الحالة"]}',
                style: pw.TextStyle(fontSize: 12),
              ),
            )),
          ],
        );
      },
    ),
  );

  await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
}