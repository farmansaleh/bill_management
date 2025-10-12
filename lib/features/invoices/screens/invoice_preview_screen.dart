import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/models/company.dart';
import '../../../shared/services/company_service.dart';
import '../../../shared/services/pdf_service.dart';

/// Invoice preview screen showing the PDF preview
class InvoicePreviewScreen extends ConsumerStatefulWidget {
  final Invoice invoice;

  const InvoicePreviewScreen({
    super.key,
    required this.invoice,
  });

  @override
  ConsumerState<InvoicePreviewScreen> createState() => _InvoicePreviewScreenState();
}

class _InvoicePreviewScreenState extends ConsumerState<InvoicePreviewScreen> {
  late Company _company;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCompany();
  }

  void _loadCompany() {
    setState(() {
      _isLoading = true;
    });
    
    try {
      _company = CompanyService.getOrCreateDefaultCompany();
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _downloadPDF() async {
    try {
      final pdfBytes = await PDFService.generateInvoicePDF(widget.invoice, _company);
      final fileName = '${widget.invoice.formattedInvoiceNumber}.pdf';
      final path = await PDFService.savePDFToFile(pdfBytes, fileName);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('PDF saved to: $path'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _printPDF() async {
    try {
      final pdfBytes = await PDFService.generateInvoicePDF(widget.invoice, _company);
      await PDFService.printPDF(pdfBytes, name: widget.invoice.formattedInvoiceNumber);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _sharePDF() async {
    try {
      final pdfBytes = await PDFService.generateInvoicePDF(widget.invoice, _company);
      await PDFService.sharePDF(pdfBytes, name: '${widget.invoice.formattedInvoiceNumber}.pdf');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Preview: ${widget.invoice.formattedInvoiceNumber}'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: _downloadPDF,
            tooltip: 'Download PDF',
          ),
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: _printPDF,
            tooltip: 'Print',
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _sharePDF,
            tooltip: 'Share',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : PdfPreview(
              build: (format) => PDFService.generateInvoicePDF(widget.invoice, _company),
              allowPrinting: true,
              allowSharing: true,
              canChangeOrientation: false,
              canChangePageFormat: false,
              canDebug: false,
              pdfFileName: '${widget.invoice.formattedInvoiceNumber}.pdf',
              actions: [
                // Custom action buttons
                PdfPreviewAction(
                  icon: const Icon(Icons.save_alt),
                  onPressed: (context, build, pageFormat) async {
                    await _downloadPDF();
                  },
                ),
              ],
            ),
    );
  }
}

