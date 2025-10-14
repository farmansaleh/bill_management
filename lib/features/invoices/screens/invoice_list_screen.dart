import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_icons.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/widgets/consistent_card.dart';
import '../../../shared/widgets/progressive_disclosure.dart';
import '../providers/invoice_provider.dart';
import 'invoice_form_screen.dart';
import 'invoice_detail_screen.dart';

/// Invoice list screen for managing invoices
class InvoiceListScreen extends ConsumerWidget {
  const InvoiceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invoicesAsync = ref.watch(invoiceNotifierProvider);
    final searchQuery = ref.watch(invoiceSearchProvider);
    final filteredInvoices = ref.watch(filteredInvoicesProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Invoices'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        actions: [
          IconButton(
            icon: Icon(
              AppIcons.invoiceAdd,
              size: AppDimensions.iconSize20,
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const InvoiceFormScreen(),
                ),
              );
            },
            tooltip: 'Create Invoice',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(AppDimensions.padding12),
            child: TextField(
              onChanged: (value) {
                ref.read(invoiceSearchProvider.notifier).state = value;
              },
              decoration: InputDecoration(
                hintText: 'Search invoices...',
                prefixIcon: Icon(
                  AppIcons.search,
                  size: AppDimensions.iconSize20,
                ),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(
                          AppIcons.cancel,
                          size: AppDimensions.iconSize20,
                        ),
                        onPressed: () {
                          ref.read(invoiceSearchProvider.notifier).state = '';
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                ),
                filled: true,
                fillColor: AppColors.surface,
              ),
            ),
          ),
          
          const SizedBox(height: AppDimensions.spacing8),
          
          // Invoice list
          Expanded(
            child: _buildInvoiceList(context, ref, invoicesAsync, filteredInvoices),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceList(BuildContext context, WidgetRef ref, AsyncValue<List<Invoice>> invoicesAsync, List<Invoice> filteredInvoices) {
    return invoicesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: AppColors.error),
            const SizedBox(height: AppDimensions.spacing16),
            Text('Error loading invoices: $error'),
            const SizedBox(height: AppDimensions.spacing16),
            ElevatedButton(
              onPressed: () =>
                  ref.read(invoiceNotifierProvider.notifier).refresh(),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
      data: (invoices) {
        if (filteredInvoices.isEmpty) {
          return _buildEmptyState(context);
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.padding12),
          itemCount: filteredInvoices.length,
          itemBuilder: (context, index) {
            final invoice = filteredInvoices[index];
            return _buildInvoiceCard(context, invoice);
          },
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            AppIcons.invoices,
            size: AppDimensions.iconSize48,
            color: AppColors.grey,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Text(
            'No invoices yet',
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            'Create your first invoice to get started',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.grey,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing20),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const InvoiceFormScreen(),
                ),
              );
            },
            icon: Icon(
              AppIcons.invoiceAdd,
              size: AppDimensions.iconSize18,
            ),
            label: const Text('Create Invoice'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.onPrimary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.padding16,
                vertical: AppDimensions.padding12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceCard(BuildContext context, Invoice invoice) {
    return ConsistentCard(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => InvoiceDetailScreen(invoiceId: invoice.id),
          ),
        );
      },
      child: ProgressiveDisclosure(
        summary: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
              ),
              child: Icon(
                AppIcons.invoices,
                color: AppColors.primary,
                size: AppDimensions.iconSize20,
              ),
            ),
            const SizedBox(width: AppDimensions.spacing10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    invoice.formattedInvoiceNumber,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacing2),
                  Text(
                    invoice.customer.name,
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
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacing2),
                Text(
                  invoice.formattedIssueDate,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        details: Column(
          children: [
            const SizedBox(height: AppDimensions.spacing8),
            Row(
              children: [
                Expanded(
                  child: _buildInvoiceInfo(
                    'Items',
                    '${invoice.totalItems} items',
                    AppIcons.invoices,
                  ),
                ),
                Expanded(
                  child: _buildInvoiceInfo(
                    'Total Area',
                    invoice.formattedTotalArea,
                    AppIcons.measurement,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => InvoiceDetailScreen(invoiceId: invoice.id),
                        ),
                      );
                    },
                    icon: Icon(
                      AppIcons.invoiceView,
                      size: AppDimensions.iconSize16,
                    ),
                    label: const Text('View'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.onPrimary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.padding12,
                        vertical: AppDimensions.padding8,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => InvoiceFormScreen(invoice: invoice),
                        ),
                      );
                    },
                    icon: Icon(
                      AppIcons.edit,
                      size: AppDimensions.iconSize16,
                    ),
                    label: const Text('Edit'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.padding12,
                        vertical: AppDimensions.padding8,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing8),
                IconButton(
                  onPressed: () {
                    _showDeleteConfirmation(context, invoice);
                  },
                  icon: Icon(
                    AppIcons.delete,
                    color: AppColors.error,
                    size: AppDimensions.iconSize18,
                  ),
                  tooltip: 'Delete Invoice',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceInfo(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: AppDimensions.iconSize16,
          color: AppColors.onSurfaceVariant,
        ),
        const SizedBox(width: AppDimensions.spacing6),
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
              const SizedBox(height: AppDimensions.spacing2),
              Text(
                value,
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    switch (status.toLowerCase()) {
      case 'draft':
        color = AppColors.grey;
        break;
      case 'sent':
        color = AppColors.info;
        break;
      case 'viewed':
        color = AppColors.warning;
        break;
      case 'paid':
        color = AppColors.success;
        break;
      case 'overdue':
        color = AppColors.error;
        break;
      case 'cancelled':
        color = AppColors.grey;
        break;
      case 'refunded':
        color = AppColors.secondary;
        break;
      default:
        color = AppColors.grey;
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

  void _showDeleteConfirmation(BuildContext context, Invoice invoice) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Invoice'),
        content: Text(
          'Are you sure you want to delete invoice ${invoice.formattedInvoiceNumber}? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          Consumer(
            builder: (context, ref, child) => TextButton(
              onPressed: () async {
                try {
                  await ref.read(invoiceNotifierProvider.notifier).deleteInvoice(invoice.id);
                  if (context.mounted) {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Invoice deleted successfully'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Error deleting invoice: $e'),
                        backgroundColor: AppColors.error,
                      ),
                    );
                  }
                }
              },
              child: const Text('Delete', style: TextStyle(color: AppColors.error)),
            ),
          ),
        ],
      ),
    );
  }
}
