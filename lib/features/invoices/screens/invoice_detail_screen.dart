import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/services/pdf_service.dart';
import '../../../shared/models/company.dart';
import '../../../shared/services/database_service.dart';
import '../providers/invoice_provider.dart';
import 'package:intl/intl.dart';

/// Invoice detail screen showing complete invoice information
class InvoiceDetailScreen extends ConsumerStatefulWidget {
  final String invoiceId;

  const InvoiceDetailScreen({
    super.key,
    required this.invoiceId,
  });

  @override
  ConsumerState<InvoiceDetailScreen> createState() => _InvoiceDetailScreenState();
}

class _InvoiceDetailScreenState extends ConsumerState<InvoiceDetailScreen> {
  bool _isGeneratingPDF = false;

  @override
  Widget build(BuildContext context) {
    final invoicesAsync = ref.watch(invoiceNotifierProvider);

    return invoicesAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(
          title: const Text('Invoice Details'),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
        ),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        appBar: AppBar(
          title: const Text('Invoice Details'),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: AppColors.error),
              const SizedBox(height: AppDimensions.spacing16),
              Text('Error loading invoice: $error'),
            ],
          ),
        ),
      ),
      data: (invoices) {
        final invoice = invoices.firstWhere(
          (inv) => inv.id == widget.invoiceId,
          orElse: () => throw Exception('Invoice not found'),
        );

        return Scaffold(
          appBar: AppBar(
            title: Text(invoice.formattedInvoiceNumber),
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => _editInvoice(context, invoice),
                tooltip: 'Edit Invoice',
              ),
              PopupMenuButton<String>(
                onSelected: (value) => _handleMenuAction(context, value, invoice),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'print',
                    child: Row(
                      children: [
                        Icon(Icons.print, color: AppColors.primary),
                        SizedBox(width: AppDimensions.spacing8),
                        Text('Print'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'share',
                    child: Row(
                      children: [
                        Icon(Icons.share, color: AppColors.primary),
                        SizedBox(width: AppDimensions.spacing8),
                        Text('Share'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'download',
                    child: Row(
                      children: [
                        Icon(Icons.download, color: AppColors.primary),
                        SizedBox(width: AppDimensions.spacing8),
                        Text('Download PDF'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete, color: AppColors.error),
                        SizedBox(width: AppDimensions.spacing8),
                        Text('Delete'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          body: _isGeneratingPDF
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: AppDimensions.spacing16),
                      Text(
                        'Generating PDF...',
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(AppDimensions.padding16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildStatusCard(invoice),
                      const SizedBox(height: AppDimensions.spacing16),
                      _buildInvoiceInfo(invoice),
                      const SizedBox(height: AppDimensions.spacing16),
                      _buildCustomerInfo(invoice),
                      const SizedBox(height: AppDimensions.spacing16),
                      _buildItemsSection(invoice),
                      const SizedBox(height: AppDimensions.spacing16),
                      _buildTotalSection(invoice),
                      const SizedBox(height: AppDimensions.spacing16),
                      _buildNotesSection(invoice),
                      const SizedBox(height: AppDimensions.spacing24),
                      _buildActionButtons(context, invoice),
                    ],
                  ),
                ),
        );
      },
    );
  }

  Widget _buildStatusCard(Invoice invoice) {
    Color statusColor;
    IconData statusIcon;

    switch (invoice.paymentStatus) {
      case PaymentStatus.paid:
        statusColor = AppColors.success;
        statusIcon = Icons.check_circle;
        break;
      case PaymentStatus.pending:
        statusColor = AppColors.warning;
        statusIcon = Icons.schedule;
        break;
      case PaymentStatus.overdue:
        statusColor = AppColors.error;
        statusIcon = Icons.warning;
        break;
      case PaymentStatus.partial:
        statusColor = AppColors.info;
        statusIcon = Icons.hourglass_bottom;
        break;
      case PaymentStatus.cancelled:
        statusColor = AppColors.grey;
        statusIcon = Icons.cancel;
        break;
      case PaymentStatus.refunded:
        statusColor = AppColors.secondary;
        statusIcon = Icons.restore;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        border: Border.all(color: statusColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(statusIcon, color: statusColor, size: 32),
          const SizedBox(width: AppDimensions.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Payment Status',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacing4),
                Text(
                  invoice.paymentStatusDisplayName,
                  style: AppTextStyles.titleLarge.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceInfo(Invoice invoice) {
    return Card(
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Invoice Information',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildInfoRow('Invoice Number', invoice.formattedInvoiceNumber),
            const SizedBox(height: AppDimensions.spacing12),
            _buildInfoRow('Issue Date', invoice.formattedIssueDate),
            const SizedBox(height: AppDimensions.spacing12),
            _buildInfoRow('Due Date', invoice.formattedDueDate),
            if (invoice.paidDate != null) ...[
              const SizedBox(height: AppDimensions.spacing12),
              _buildInfoRow(
                'Paid Date',
                DateFormat('dd/MM/yyyy').format(invoice.paidDate!),
              ),
            ],
            if (invoice.paymentMethod != null) ...[
              const SizedBox(height: AppDimensions.spacing12),
              _buildInfoRow('Payment Method', invoice.paymentMethod!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerInfo(Invoice invoice) {
    return Card(
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Customer Information',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primary,
                  child: Text(
                    invoice.customer.name.isNotEmpty ? invoice.customer.name[0].toUpperCase() : '?',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: AppColors.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        invoice.customer.name,
                        style: AppTextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacing4),
                      Text(
                        invoice.customer.mobile,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      if (invoice.customer.email != null &&
                          invoice.customer.email!.isNotEmpty) ...[
                        const SizedBox(height: AppDimensions.spacing4),
                        Text(
                          invoice.customer.email!,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                      if (invoice.customer.hasAddress) ...[
                        const SizedBox(height: AppDimensions.spacing4),
                        Text(
                          invoice.customer.fullAddress,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsSection(Invoice invoice) {
    return Card(
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Items',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  '${invoice.items.length} item(s)',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing16),
            ...invoice.items.asMap().entries.map((entry) => _buildItemRow(entry.value, entry.key, invoice.items.length)),
          ],
        ),
      ),
    );
  }

  Widget _buildItemRow(item, int index, int total) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.padding12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.product.name,
                      style: AppTextStyles.titleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacing4),
                    if (item.width > 0 && item.height > 0)
                      Text(
                        'Size: ${item.width}" × ${item.height}"',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${item.quantity} × ₹${item.unitPrice.toStringAsFixed(2)}',
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: AppDimensions.spacing4),
                  Text(
                    '₹${item.totalAmount.toStringAsFixed(2)}',
                    style: AppTextStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (index < total - 1) ...[
            const SizedBox(height: AppDimensions.spacing12),
            const Divider(),
          ],
        ],
      ),
    );
  }

  Widget _buildTotalSection(Invoice invoice) {
    return Card(
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          children: [
            _buildTotalRow('Subtotal', invoice.formattedSubtotal),
            if (invoice.discountAmount > 0) ...[
              const SizedBox(height: AppDimensions.spacing8),
              _buildTotalRow('Discount', '-${invoice.formattedDiscountAmount}',
                  color: AppColors.success),
            ],
            if (invoice.taxAmount > 0) ...[
              const SizedBox(height: AppDimensions.spacing8),
              _buildTotalRow('Tax (${invoice.taxRate.toStringAsFixed(1)}%)',
                  invoice.formattedTaxAmount),
            ],
            const SizedBox(height: AppDimensions.spacing12),
            const Divider(thickness: 2),
            const SizedBox(height: AppDimensions.spacing12),
            _buildTotalRow(
              'Total',
              invoice.formattedTotalAmount,
              isTotal: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesSection(Invoice invoice) {
    if (invoice.notes == null || invoice.notes!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notes',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing12),
            Text(
              invoice.notes!,
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, Invoice invoice) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => _downloadPDF(invoice),
            icon: const Icon(Icons.picture_as_pdf),
            label: const Text('Download PDF'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.onPrimary,
              padding: const EdgeInsets.all(AppDimensions.padding16),
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.spacing12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _printInvoice(invoice),
                icon: const Icon(Icons.print),
                label: const Text('Print'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(AppDimensions.padding16),
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.spacing12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _shareInvoice(invoice),
                icon: const Icon(Icons.share),
                label: const Text('Share'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(AppDimensions.padding16),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTotalRow(String label, String value,
      {bool isTotal = false, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold)
              : AppTextStyles.bodyMedium,
        ),
        Text(
          value,
          style: isTotal
              ? AppTextStyles.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color ?? AppColors.primary,
                )
              : AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
        ),
      ],
    );
  }

  void _editInvoice(BuildContext context, Invoice invoice) {
    // TODO: Navigate to invoice edit screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Edit feature coming soon')),
    );
  }

  void _handleMenuAction(BuildContext context, String action, Invoice invoice) {
    switch (action) {
      case 'print':
        _printInvoice(invoice);
        break;
      case 'share':
        _shareInvoice(invoice);
        break;
      case 'download':
        _downloadPDF(invoice);
        break;
      case 'delete':
        _showDeleteDialog(context, invoice);
        break;
    }
  }

  Future<void> _downloadPDF(Invoice invoice) async {
    setState(() {
      _isGeneratingPDF = true;
    });

    try {
      // Get company info
      final companyBox = DatabaseService.companyBox;
      final Company company;
      
      if (companyBox.isEmpty) {
        // Create default company
        company = Company(
          id: 'default',
          name: 'LuxView Aluminum Fabrication',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      } else {
        company = companyBox.values.first;
      }

      final pdfBytes = await PDFService.generateInvoicePDF(invoice, company);
      final fileName = '${invoice.formattedInvoiceNumber}.pdf';
      final path = await PDFService.savePDFToFile(pdfBytes, fileName);

      if (mounted) {
        setState(() {
          _isGeneratingPDF = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('PDF saved to: $path'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isGeneratingPDF = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error generating PDF: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _printInvoice(Invoice invoice) async {
    try {
      // Get company info
      final companyBox = DatabaseService.companyBox;
      final Company company;
      
      if (companyBox.isEmpty) {
        company = Company(
          id: 'default',
          name: 'LuxView Aluminum Fabrication',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      } else {
        company = companyBox.values.first;
      }

      final pdfBytes = await PDFService.generateInvoicePDF(invoice, company);
      await PDFService.printPDF(pdfBytes, name: invoice.formattedInvoiceNumber);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error printing: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _shareInvoice(Invoice invoice) async {
    try {
      // Get company info
      final companyBox = DatabaseService.companyBox;
      final Company company;
      
      if (companyBox.isEmpty) {
        company = Company(
          id: 'default',
          name: 'LuxView Aluminum Fabrication',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      } else {
        company = companyBox.values.first;
      }

      final pdfBytes = await PDFService.generateInvoicePDF(invoice, company);
      await PDFService.sharePDF(pdfBytes, name: '${invoice.formattedInvoiceNumber}.pdf');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error sharing: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _showDeleteDialog(BuildContext context, Invoice invoice) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Invoice'),
        content: Text(
          'Are you sure you want to delete ${invoice.formattedInvoiceNumber}? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _deleteInvoice(invoice);
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteInvoice(Invoice invoice) async {
    try {
      await ref.read(invoiceNotifierProvider.notifier).deleteInvoice(invoice.id);
      
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invoice deleted successfully'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting invoice: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}

