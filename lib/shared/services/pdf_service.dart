import 'dart:io';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import '../models/invoice.dart';
import '../models/customer.dart';
import '../models/company.dart';
import '../../core/constants/app_constants.dart';
import 'asset_service.dart';

/// PDF service for generating invoices and other documents
class PDFService {
  // App's primary color (Deep Teal/Blue - #004F7F)
  static const primaryColor = PdfColor.fromInt(0xFF004F7F);
  static const primaryLight = PdfColor.fromInt(0xFF2C7AA5);
  static const primaryDark = PdfColor.fromInt(0xFF003D60);
  static const primaryContainer = PdfColor.fromInt(0xFFE3F2FD);

  /// Generate invoice PDF
  static Future<Uint8List> generateInvoicePDF(Invoice invoice, Company company) async {
    final pdf = pw.Document();

    // Load Unicode-compatible font with lazy loading for better performance
    final fontData = await AssetService.getFont();
    final fontDataBold = await AssetService.getFontBold();

    // Load logo image with lazy loading
    pw.ImageProvider? logoImage;
    try {
      final logoData = await AssetService.getLogo();
      if (logoData.isNotEmpty) {
        logoImage = pw.MemoryImage(logoData);
      }
    } catch (e) {
      // Logo not found, continue without it
      logoImage = null;
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        theme: pw.ThemeData.withFont(
          base: fontData,
          bold: fontDataBold,
        ),
        build: (pw.Context context) {
          return [
            _buildInvoiceHeader(invoice, company, logoImage),
            pw.SizedBox(height: 20),
            _buildCustomerInfo(invoice),
            pw.SizedBox(height: 20),
            _buildInvoiceItems(invoice),
            pw.SizedBox(height: 20),
            _buildInvoiceSummary(invoice),
            pw.SizedBox(height: 20),
            // Add specifications table if available
            if (invoice.specifications.isNotEmpty) ...[
              _buildSpecificationsTable(invoice),
              pw.SizedBox(height: 20),
            ],
            // Add notes if available
            if (invoice.notes != null && invoice.notes!.isNotEmpty) ...[
              _buildNotesSection(invoice),
              pw.SizedBox(height: 20),
            ],
            _buildInvoiceFooter(company),
          ];
        },
      ),
    );

    return pdf.save();
  }

  /// Build invoice header
  static pw.Widget _buildInvoiceHeader(Invoice invoice, Company company, pw.ImageProvider? logoImage) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Logo
              if (logoImage != null) ...[
                pw.Container(
                  width: 60,
                  height: 60,
                  child: pw.Image(logoImage, fit: pw.BoxFit.contain),
                ),
                pw.SizedBox(width: 12),
              ],
              // Company Info
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      AppConstants.companyName,
                      style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                        color: primaryDark,
                      ),
                    ),
                    pw.SizedBox(height: 2),
                    pw.Text(
                      AppConstants.companyTagline,
                      style: pw.TextStyle(
                        fontSize: 10,
                        color: PdfColors.grey600,
                      ),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Text(
                      AppConstants.companyAddress,
                      style: pw.TextStyle(fontSize: 9),
                    ),
                    pw.SizedBox(height: 2),
                    pw.Text(
                      '${AppConstants.companyCity}, ${AppConstants.companyState} ${AppConstants.companyZipCode}',
                      style: pw.TextStyle(fontSize: 9),
                    ),
                    pw.SizedBox(height: 2),
                    pw.Text(
                      'Phone: ${AppConstants.companyPhone}',
                      style: pw.TextStyle(fontSize: 9),
                    ),
                    pw.SizedBox(height: 2),
                    pw.Text(
                      'Email: ${AppConstants.companyEmail}',
                      style: pw.TextStyle(fontSize: 9),
                    ),
                    if (AppConstants.companyWebsite.isNotEmpty) ...[
                      pw.SizedBox(height: 2),
                      pw.Text(
                        'Website: ${AppConstants.companyWebsite}',
                        style: pw.TextStyle(fontSize: 9),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        pw.SizedBox(width: 20),
        // Invoice Info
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
          ],
        ),
      ],
    );
  }

  /// Build customer information
  static pw.Widget _buildCustomerInfo(Invoice invoice) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(16),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: primaryColor, width: 1.5),
        borderRadius: pw.BorderRadius.circular(8),
        color: primaryContainer,
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'BILL TO:',
            style: pw.TextStyle(
              fontSize: 11,
              fontWeight: pw.FontWeight.bold,
              color: primaryDark,
            ),
          ),
          pw.Divider(color: primaryColor, height: 8, thickness: 1),
          pw.SizedBox(height: 4),
          pw.Text(
            invoice.customerDisplayName,
            style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
          ),
          if (invoice.customer.mobile.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Row(
              children: [
                pw.Text('Phone: ', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
                pw.Text(
                  invoice.customer.mobile,
                  style: const pw.TextStyle(fontSize: 10),
                ),
              ],
            ),
          ],
          if (invoice.customer.email != null && invoice.customer.email!.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Row(
              children: [
                pw.Text('Email: ', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
                pw.Text(
                  invoice.customer.email!,
                  style: const pw.TextStyle(fontSize: 10),
                ),
              ],
            ),
          ],
          // Show delivery address if available, otherwise show customer address
          if (invoice.deliveryAddress != null && invoice.deliveryAddress!.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text('Delivery Address: ', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
                pw.Expanded(
                  child: pw.Text(
                    invoice.deliveryAddress!,
                    style: const pw.TextStyle(fontSize: 10),
                  ),
                ),
              ],
            ),
          ] else if (invoice.customer.hasAddress) ...[
            pw.SizedBox(height: 2),
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text('Address: ', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
                pw.Expanded(
                  child: pw.Text(
                    invoice.customer.fullAddress,
                    style: const pw.TextStyle(fontSize: 10),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// Build invoice items table
  static pw.Widget _buildInvoiceItems(Invoice invoice) {
    return pw.Table(
      border: pw.TableBorder.all(color: primaryColor, width: 1.5),
      columnWidths: {
        0: const pw.FlexColumnWidth(2.5), // Product
        1: const pw.FlexColumnWidth(1), // Width
        2: const pw.FlexColumnWidth(1), // Height
        3: const pw.FlexColumnWidth(1), // Sq.Ft
        4: const pw.FlexColumnWidth(1), // Qty
        5: const pw.FlexColumnWidth(1.2), // Rate
        6: const pw.FlexColumnWidth(1.5), // Total
      },
      children: [
        // Header
        pw.TableRow(
          decoration: pw.BoxDecoration(
            color: primaryDark,
          ),
          children: [
            _buildTableCell('Product', isHeader: true, headerColor: PdfColors.white),
            _buildTableCell('Width', isHeader: true, headerColor: PdfColors.white),
            _buildTableCell('Height', isHeader: true, headerColor: PdfColors.white),
            _buildTableCell('Sq.Ft', isHeader: true, headerColor: PdfColors.white),
            _buildTableCell('Qty', isHeader: true, headerColor: PdfColors.white),
            _buildTableCell('Rate', isHeader: true, headerColor: PdfColors.white),
            _buildTableCell('Total', isHeader: true, headerColor: PdfColors.white),
          ],
        ),
        // Items
        ...invoice.items.asMap().entries.map((entry) {
          final item = entry.value;
          final index = entry.key;
          final isEven = index % 2 == 0;
          return pw.TableRow(
            decoration: pw.BoxDecoration(
              color: isEven ? PdfColors.grey50 : PdfColors.white,
            ),
            children: [
              _buildTableCell(item.product.name),
              _buildTableCell(item.width > 0 ? '${item.width.toStringAsFixed(0)}"' : '-'),
              _buildTableCell(item.height > 0 ? '${item.height.toStringAsFixed(0)}"' : '-'),
              _buildTableCell(item.area > 0 ? item.area.toStringAsFixed(2) : '-'),
              _buildTableCell(item.quantity.toStringAsFixed(0)),
              _buildTableCell('Rs. ${item.unitPrice.toStringAsFixed(2)}'),
              _buildTableCell('Rs. ${item.totalAmount.toStringAsFixed(2)}', isBold: true),
            ],
          );
        }),
      ],
    );
  }

  /// Build table cell
  static pw.Widget _buildTableCell(String text, {bool isHeader = false, PdfColor? headerColor, bool isBold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        _convertCurrencyForPDF(text),
        style: pw.TextStyle(
          fontSize: isHeader ? 10 : 9,
          fontWeight: (isHeader || isBold) ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: headerColor,
        ),
        textAlign: isHeader ? pw.TextAlign.center : pw.TextAlign.left,
      ),
    );
  }

  /// Build invoice summary
  static pw.Widget _buildInvoiceSummary(Invoice invoice) {
    return pw.Row(
      children: [
        pw.Spacer(),
        pw.Container(
          width: 220,
          padding: const pw.EdgeInsets.all(16),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: primaryColor, width: 1.5),
            borderRadius: pw.BorderRadius.circular(8),
            color: PdfColors.grey50,
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              if (invoice.discountAmount > 0)
                _buildSummaryRow('Discount:', '-${invoice.formattedDiscountAmount}'),
              if (invoice.taxAmount > 0)
                _buildSummaryRow('Tax:', invoice.formattedTaxAmount),
              if (invoice.discountAmount > 0 || invoice.taxAmount > 0)
                pw.Divider(color: primaryColor, thickness: 1.5),
              if (invoice.discountAmount > 0 || invoice.taxAmount > 0)
                pw.SizedBox(height: 4),
              _buildSummaryRow(
                'Total Amount:',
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
            _convertCurrencyForPDF(value),
            style: pw.TextStyle(
              fontSize: isTotal ? 12 : 10,
              fontWeight: isTotal ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  /// Convert currency symbol for PDF compatibility
  static String _convertCurrencyForPDF(String value) {
    // Replace ₹ symbol with "Rs." for better PDF compatibility with Helvetica font
    return value.replaceAll('₹', 'Rs.');
  }

  /// Build specifications table
  static pw.Widget _buildSpecificationsTable(Invoice invoice) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'NOTES & SPECIFICATION',
          style: pw.TextStyle(
            fontSize: 11,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey400),
          children: [
            // Header row
            pw.TableRow(
              decoration: const pw.BoxDecoration(color: PdfColors.grey200),
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(6),
                  child: pw.Text(
                    'Specification',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(6),
                  child: pw.Text(
                    'Description',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            // Specification rows
            ...invoice.specifications.map((spec) => pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(6),
                  child: pw.Text(
                    spec.title,
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(6),
                  child: pw.Text(
                    spec.description,
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                ),
              ],
            )),
          ],
        ),
      ],
    );
  }

  /// Build notes section
  static pw.Widget _buildNotesSection(Invoice invoice) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Notes:',
          style: pw.TextStyle(
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          invoice.notes!,
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
        ),
      ],
    );
  }

  /// Build invoice footer
  static pw.Widget _buildInvoiceFooter(Company company) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // if (company.termsAndConditions != null && company.termsAndConditions!.isNotEmpty) ...[
        //   pw.Text(
        //     'Terms & Conditions:',
        //     style: pw.TextStyle(
        //       fontSize: 10,
        //       fontWeight: pw.FontWeight.bold,
        //     ),
        //   ),
        //   pw.SizedBox(height: 4),
        //   pw.Text(
        //     company.termsAndConditions!,
        //     style: pw.TextStyle(fontSize: 9),
        //   ),
        //   pw.SizedBox(height: 12),
        // ],
        pw.Text(
          AppConstants.companyInvoiceFooter,
          style: pw.TextStyle(
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 8),
        if (AppConstants.companyTaxId.isNotEmpty) ...[
          pw.Text(
            'Tax ID: ${AppConstants.companyTaxId}',
            style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
          ),
          pw.SizedBox(height: 4),
        ],
        if (AppConstants.companyRegistrationNumber.isNotEmpty) ...[
          pw.Text(
            'Registration: ${AppConstants.companyRegistrationNumber}',
            style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
          ),
          pw.SizedBox(height: 4),
        ],
        pw.Text(
          '${AppConstants.companyName} | ${AppConstants.companyAddress}',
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
