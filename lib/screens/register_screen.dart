import '../../services/pdf_services.dart';

void_generatePdf() async {
  final pdfService = PdfService();

  final pdfFile = await pdfService.generatePatientPdf(
    name: 'Neeraj',
    phone: '9876543210',
    address: 'Alappuzha',
    executive: 'SAREEJITH',
    payment: 'Cash',
    totalAmount: 1000,
    discountAmount: 100,
    advanceAmount: 500,
    balanceAmount: 400,
    dateTime: '05/08/2025 - 04:00 PM',
    treatments: ['Massage', 'Oil Bath'],
    branch: 'a Branch',
    location: 'Kerala',
  );
}
