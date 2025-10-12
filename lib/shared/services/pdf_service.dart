import 'dart:io';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import '../models/invoice.dart';
import '../models/customer.dart';
import '../models/company.dart';

/// PDF service for generating invoices and other documents
class PDFService {
  /// Generate invoice PDF
  static Future<Uint8List> generateInvoicePDF(Invoice invoice, Company company) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            _buildInvoiceHeader(invoice, company),
            pw.SizedBox(height: 20),
            _buildCustomerInfo(invoice),
            pw.SizedBox(height: 20),
            _buildInvoiceItems(invoice),
            pw.SizedBox(height: 20),
            _buildInvoiceSummary(invoice),
            pw.SizedBox(height: 30),
            _buildInvoiceFooter(company),
          ];
        },
      ),
    );

    return pdf.save();
  }

  /// Build invoice header
  static pw.Widget _buildInvoiceHeader(Invoice invoice, Company company) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              company.displayName,
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.blue900,
              ),
            ),
            if (company.tagline != null) ...[
              pw.SizedBox(height: 4),
              pw.Text(
                company.tagline!,
                style: pw.TextStyle(
                  fontSize: 12,
                  color: PdfColors.grey600,
                ),
              ),
            ],
            pw.SizedBox(height: 8),
            pw.Text(
              company.fullAddress,
              style: pw.TextStyle(fontSize: 10),
            ),
            if (company.contactInfo.isNotEmpty) ...[
              pw.SizedBox(height: 4),
              pw.Text(
                company.contactInfo,
                style: pw.TextStyle(fontSize: 10),
              ),
            ],
          ],
        ),
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            pw.Text(
              'INVOICE',
              style: pw.TextStyle(
                fontSize: 28,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.blue900,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              invoice.formattedInvoiceNumber,
              style: pw.TextStyle(
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              'Date: ${invoice.formattedIssueDate}',
              style: pw.TextStyle(fontSize: 10),
            ),
            pw.Text(
              'Due: ${invoice.formattedDueDate}',
              style: pw.TextStyle(fontSize: 10),
            ),
          ],
        ),
      ],
    );
  }

  /// Build customer information
  static pw.Widget _buildCustomerInfo(Invoice invoice) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Bill To:',
            style: pw.TextStyle(
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            invoice.customerDisplayName,
            style: pw.TextStyle(fontSize: 11),
          ),
          if (invoice.customer.phone != null && invoice.customer.phone!.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              invoice.customer.phone!,
              style: pw.TextStyle(fontSize: 10),
            ),
          ],
          if (invoice.customer.address != null && invoice.customer.address!.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              invoice.customer.address!,
              style: pw.TextStyle(fontSize: 10),
            ),
          ],
        ],
      ),
    );
  }

  /// Build invoice items table
  static pw.Widget _buildInvoiceItems(Invoice invoice) {
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey300),
      columnWidths: {
        0: const pw.FlexColumnWidth(3), // Description
        1: const pw.FlexColumnWidth(1), // Qty
        2: const pw.FlexColumnWidth(1), // Size
        3: const pw.FlexColumnWidth(1), // Rate
        4: const pw.FlexColumnWidth(1), // Amount
      },
      children: [
        // Header
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.grey100),
          children: [
            _buildTableCell('Description', isHeader: true),
            _buildTableCell('Qty', isHeader: true),
            _buildTableCell('Size', isHeader: true),
            _buildTableCell('Rate', isHeader: true),
            _buildTableCell('Amount', isHeader: true),
          ],
        ),
        // Items
        ...invoice.items.map((item) => pw.TableRow(
          children: [
            _buildTableCell(item.product.name),
            _buildTableCell(item.quantity.toStringAsFixed(2)),
            _buildTableCell('${item.width}" × ${item.height}"'),
            _buildTableCell('₹${item.unitPrice.toStringAsFixed(2)}'),
            _buildTableCell('₹${item.totalAmount.toStringAsFixed(2)}'),
          ],
        )),
      ],
    );
  }

  /// Build table cell
  static pw.Widget _buildTableCell(String text, {bool isHeader = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: isHeader ? 10 : 9,
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
    );
  }

  /// Build invoice summary
  static pw.Widget _buildInvoiceSummary(Invoice invoice) {
    return pw.Row(
      children: [
        pw.Spacer(),
        pw.Container(
          width: 200,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              _buildSummaryRow('Subtotal:', invoice.formattedSubtotal),
              if (invoice.discountAmount > 0)
                _buildSummaryRow('Discount:', '-${invoice.formattedDiscountAmount}'),
              if (invoice.taxAmount > 0)
                _buildSummaryRow('Tax:', invoice.formattedTaxAmount),
              pw.Divider(),
              _buildSummaryRow(
                'Total:',
                invoice.formattedTotalAmount,
                isTotal: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Build summary row
  static pw.Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: isTotal ? 12 : 10,
              fontWeight: isTotal ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: isTotal ? 12 : 10,
              fontWeight: isTotal ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  /// Build invoice footer
  static pw.Widget _buildInvoiceFooter(Company company) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        if (company.termsAndConditions != null && company.termsAndConditions!.isNotEmpty) ...[
          pw.Text(
            'Terms & Conditions:',
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            company.termsAndConditions!,
            style: pw.TextStyle(fontSize: 9),
          ),
          pw.SizedBox(height: 12),
        ],
        pw.Text(
          'Thank you for your business!',
          style: pw.TextStyle(
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          company.invoiceFooter,
          style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
        ),
      ],
    );
  }

  /// Save PDF to file
  static Future<String> savePDFToFile(Uint8List pdfBytes, String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$fileName');
    await file.writeAsBytes(pdfBytes);
    return file.path;
  }

  /// Print PDF
  static Future<void> printPDF(Uint8List pdfBytes, {String? name}) async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdfBytes,
      name: name ?? 'Invoice',
    );
  }

  /// Share PDF
  static Future<void> sharePDF(Uint8List pdfBytes, {String? name}) async {
    await Printing.sharePdf(
      bytes: pdfBytes,
      filename: name ?? 'invoice.pdf',
    );
  }
}
