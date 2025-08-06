import 'dart:io';

import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';

class PdfService {
  Future<File> generatePatientPdf({
    required String name,
    required String phone,
    required String address,
    required String executive,
    required String payment,
    required double totalAmount,
    required double discountAmount,
    required double advanceAmount,
    required double balanceAmount,
    required String dateTime,
    required List<String> treatments,
    required String branch,
    required String location,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                "Patient Registration",
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Text("Name: $name"),
              pw.Text("Phone: $phone"),
              pw.Text("Address: $address"),
              pw.Text("Executive: $executive"),
              pw.Text("Payment Method: $payment"),
              pw.Text("Date & Time: $dateTime"),
              pw.SizedBox(height: 10),
              pw.Text("Branch: $branch"),
              pw.Text("Location: $location"),
              pw.SizedBox(height: 10),
              pw.Text("Treatments: ${treatments.join(', ')}"),
              pw.SizedBox(height: 10),
              pw.Text("Total Amount: ₹${totalAmount.toStringAsFixed(2)}"),
              pw.Text("Discount: ₹${discountAmount.toStringAsFixed(2)}"),
              pw.Text("Advance: ₹${advanceAmount.toStringAsFixed(2)}"),
              pw.Text("Balance: ₹${balanceAmount.toStringAsFixed(2)}"),
            ],
          );
        },
      ),
    );

    final output = await getTemporaryDirectory();
    final file = File("${output.path}/${name}_report.pdf");
    await file.writeAsBytes(await pdf.save());
    return file;
  }
}
