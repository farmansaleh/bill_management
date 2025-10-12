import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/models/invoice.dart';
import '../providers/customer_provider.dart';
import '../../invoices/providers/invoice_provider.dart';
import '../../invoices/screens/invoice_detail_screen.dart';
import '../../invoices/screens/invoice_form_screen.dart';
import 'customer_form_screen.dart';

/// Customer detail screen showing complete customer information and history
class CustomerDetailScreen extends ConsumerWidget {
  final String customerId;

  const CustomerDetailScreen({
    super.key,
    required this.customerId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customersAsync = ref.watch(customerNotifierProvider);
    final invoicesAsync = ref.watch(invoiceNotifierProvider);

    return customersAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(
          title: const Text('Customer Details'),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
        ),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        appBar: AppBar(
          title: const Text('Customer Details'),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: AppColors.error),
              const SizedBox(height: AppDimensions.spacing16),
              Text('Error loading customer: $error'),
            ],
          ),
        ),
      ),
      data: (customers) {
        Customer? customer;
        try {
          customer = customers.firstWhere((c) => c.id == customerId);
        } catch (e) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Customer Details'),
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.onPrimary,
            ),
            body: const Center(
              child: Text('Customer not found'),
            ),
          );
        }

        // Get customer invoices
        final customerInvoices = invoicesAsync.value
            ?.where((invoice) => invoice.customer.id == customerId)
            .toList() ??
            [];

        return Scaffold(
          appBar: AppBar(
            title: Text(customer.name),
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => _editCustomer(context, customer!),
                tooltip: 'Edit Customer',
              ),
              PopupMenuButton<String>(
                onSelected: (value) => _handleMenuAction(context, value, customer!, ref),
                itemBuilder: (context) => [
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
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.padding16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCustomerInfo(customer),
                const SizedBox(height: AppDimensions.spacing16),
                _buildStatistics(customer, customerInvoices),
                const SizedBox(height: AppDimensions.spacing16),
                _buildInvoicesSection(context, customerInvoices),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              // Navigate to invoice creation with this customer pre-selected
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const InvoiceFormScreen(),
                ),
              );
            },
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            icon: const Icon(Icons.receipt_long, size: 22),
            label: const Text(
              'New Invoice',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
                letterSpacing: 0.5,
              ),
            ),
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        );
      },
    );
  }

  Widget _buildCustomerInfo(Customer customer) {
    return Card(
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    customer.name.isNotEmpty ? customer.name[0].toUpperCase() : '?',
                    style: AppTextStyles.headlineMedium.copyWith(
                      color: AppColors.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customer.name,
                        style: AppTextStyles.titleLarge.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacing4),
                      _buildStatusChip(customer.statusDisplayName, customer.status),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing20),
            const Divider(),
            const SizedBox(height: AppDimensions.spacing16),
            _buildInfoItem(Icons.phone, 'Phone', customer.mobile),
            if (customer.email != null && customer.email!.isNotEmpty) ...[
              const SizedBox(height: AppDimensions.spacing12),
              _buildInfoItem(Icons.email, 'Email', customer.email!),
            ],
            if (customer.hasAddress) ...[
              const SizedBox(height: AppDimensions.spacing12),
              _buildInfoItem(Icons.location_on, 'Address', customer.fullAddress),
            ],
            if (customer.notes != null && customer.notes!.isNotEmpty) ...[
              const SizedBox(height: AppDimensions.spacing12),
              _buildInfoItem(Icons.note, 'Notes', customer.notes!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: AppDimensions.spacing12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppDimensions.spacing4),
              Text(
                value,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip(String status, CustomerStatus customerStatus) {
    Color color;
    switch (customerStatus) {
      case CustomerStatus.active:
        color = AppColors.success;
        break;
      case CustomerStatus.inactive:
        color = AppColors.grey;
        break;
      case CustomerStatus.suspended:
        color = AppColors.warning;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.padding8,
        vertical: AppDimensions.padding4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      child: Text(
        status,
        style: AppTextStyles.labelSmall.copyWith(
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildStatistics(Customer customer, List<Invoice> customerInvoices) {
    final totalInvoices = customerInvoices.length;
    final paidInvoices = customerInvoices
        .where((inv) => inv.paymentStatus == PaymentStatus.paid)
        .length;
    final totalRevenue = customerInvoices.fold(
        0.0, (sum, invoice) => sum + invoice.totalAmount);
    final paidRevenue = customerInvoices
        .where((inv) => inv.paymentStatus == PaymentStatus.paid)
        .fold(0.0, (sum, invoice) => sum + invoice.totalAmount);
    final pendingRevenue = totalRevenue - paidRevenue;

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
              'Statistics',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Invoices',
                    totalInvoices.toString(),
                    Icons.receipt_long,
                    AppColors.primary,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: _buildStatCard(
                    'Paid Invoices',
                    paidInvoices.toString(),
                    Icons.check_circle,
                    AppColors.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing12),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Revenue',
                    '₹${totalRevenue.toStringAsFixed(2)}',
                    Icons.attach_money,
                    AppColors.primary,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: _buildStatCard(
                    'Pending Amount',
                    '₹${pendingRevenue.toStringAsFixed(2)}',
                    Icons.schedule,
                    AppColors.warning,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing4),
          Text(
            value,
            style: AppTextStyles.titleMedium.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoicesSection(BuildContext context, List<Invoice> customerInvoices) {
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
              'Invoice History',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            if (customerInvoices.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.padding24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.receipt_outlined,
                        size: 48,
                        color: AppColors.grey,
                      ),
                      const SizedBox(height: AppDimensions.spacing12),
                      Text(
                        'No invoices yet',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...customerInvoices.asMap().entries.map((entry) => _buildInvoiceItem(context, entry.value, entry.key, customerInvoices.length)),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceItem(BuildContext context, Invoice invoice, int index, int total) {
    Color statusColor;
    switch (invoice.paymentStatus) {
      case PaymentStatus.paid:
        statusColor = AppColors.success;
        break;
      case PaymentStatus.pending:
        statusColor = AppColors.warning;
        break;
      case PaymentStatus.overdue:
        statusColor = AppColors.error;
        break;
      case PaymentStatus.partial:
        statusColor = AppColors.info;
        break;
      case PaymentStatus.cancelled:
        statusColor = AppColors.grey;
        break;
      case PaymentStatus.refunded:
        statusColor = AppColors.secondary;
        break;
    }

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => InvoiceDetailScreen(invoiceId: invoice.id),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppDimensions.padding12),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppDimensions.radius8),
                  ),
                  child: const Icon(
                    Icons.receipt,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        invoice.formattedInvoiceNumber,
                        style: AppTextStyles.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacing4),
                      Text(
                        invoice.formattedIssueDate,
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
                      invoice.formattedTotalAmount,
                      style: AppTextStyles.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacing4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.padding8,
                        vertical: AppDimensions.padding4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppDimensions.radius8),
                      ),
                      child: Text(
                        invoice.paymentStatusDisplayName,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: statusColor,
                          fontWeight: FontWeight.w500,
                        ),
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
      ),
    );
  }

  void _editCustomer(BuildContext context, Customer customer) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CustomerFormScreen(customer: customer),
      ),
    );
  }

  void _handleMenuAction(BuildContext context, String action, Customer customer, WidgetRef ref) {
    if (action == 'delete') {
      _showDeleteDialog(context, customer, ref);
    }
  }

  void _showDeleteDialog(BuildContext context, Customer customer, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Customer'),
        content: Text(
          'Are you sure you want to delete ${customer.name}? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _deleteCustomer(context, customer, ref);
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteCustomer(BuildContext context, Customer customer, WidgetRef ref) async {
    try {
      await ref.read(customerNotifierProvider.notifier).deleteCustomer(customer.id);
      
      if (context.mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Customer deleted successfully'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting customer: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}

