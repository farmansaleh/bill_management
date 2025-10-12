import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/models/product.dart';
import '../../../shared/models/invoice.dart';
import '../providers/product_provider.dart';
import '../../invoices/providers/invoice_provider.dart';
import '../../invoices/screens/invoice_detail_screen.dart';
import '../../invoices/screens/invoice_form_screen.dart';
import '../widgets/add_product_modal.dart';

/// Product detail screen showing complete product information and usage history
class ProductDetailScreen extends ConsumerWidget {
  final String productId;

  const ProductDetailScreen({
    super.key,
    required this.productId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productNotifierProvider);
    final invoicesAsync = ref.watch(invoiceNotifierProvider);

    return productsAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(
          title: const Text('Product Details'),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
        ),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        appBar: AppBar(
          title: const Text('Product Details'),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: AppColors.error),
              const SizedBox(height: AppDimensions.spacing16),
              Text('Error loading product: $error'),
            ],
          ),
        ),
      ),
      data: (products) {
        Product? product;
        try {
          product = products.firstWhere((p) => p.id == productId);
        } catch (e) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Product Details'),
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.onPrimary,
            ),
            body: const Center(
              child: Text('Product not found'),
            ),
          );
        }

        // Get invoices that use this product
        final productInvoices = invoicesAsync.value
                ?.where((invoice) => invoice.items.any(
                      (item) => item.product.id == productId,
                    ))
                .toList() ??
            [];

        // Calculate usage statistics
        int totalUsageCount = 0;
        double totalRevenue = 0.0;

        for (final invoice in productInvoices) {
          for (final item in invoice.items) {
            if (item.product.id == productId) {
              totalUsageCount += item.quantity.toInt();
              totalRevenue += item.totalAmount;
            }
          }
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(product.name),
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => _editProduct(context, product!),
                tooltip: 'Edit Product',
              ),
              PopupMenuButton<String>(
                onSelected: (value) =>
                    _handleMenuAction(context, value, product!, ref),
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
                _buildProductInfo(product),
                const SizedBox(height: AppDimensions.spacing16),
                _buildStatistics(
                  productInvoices.length,
                  totalUsageCount,
                  totalRevenue,
                ),
                const SizedBox(height: AppDimensions.spacing16),
                _buildInvoicesSection(context, productInvoices, productId),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              // Navigate to invoice creation with this product pre-selected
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

  Widget _buildProductInfo(Product product) {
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
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  ),
                  child: const Icon(
                    Icons.inventory,
                    color: AppColors.primary,
                    size: 40,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: AppTextStyles.titleLarge.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacing8),
                      Text(
                        'Product',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing20),
            const Divider(),
            const SizedBox(height: AppDimensions.spacing16),
            _buildInfoItem(
              Icons.calendar_today,
              'Created',
              product.formattedCreatedAt,
            ),
            const SizedBox(height: AppDimensions.spacing12),
            _buildInfoItem(
              Icons.update,
              'Last Updated',
              product.formattedUpdatedAt,
            ),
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

  Widget _buildStatistics(
    int invoiceCount,
    int usageCount,
    double totalRevenue,
  ) {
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
              'Usage Statistics',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Invoices',
                    invoiceCount.toString(),
                    Icons.receipt_long,
                    AppColors.primary,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: _buildStatCard(
                    'Total Units',
                    usageCount.toString(),
                    Icons.numbers,
                    AppColors.info,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing12),
            _buildStatCard(
              'Total Revenue Generated',
              '₹${totalRevenue.toStringAsFixed(2)}',
              Icons.attach_money,
              AppColors.success,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
      String label, String value, IconData icon, Color color) {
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

  Widget _buildInvoicesSection(
    BuildContext context,
    List<Invoice> productInvoices,
    String productId,
  ) {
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
              'Usage History',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            if (productInvoices.isEmpty)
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
                        'Not used in any invoices yet',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...productInvoices.asMap().entries.map(
                  (entry) => _buildInvoiceItem(context, entry.value, productId, entry.key, productInvoices.length)),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceItem(
      BuildContext context, Invoice invoice, String productId, int index, int total) {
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

    // Get the specific item for this product
    final productItem = invoice.items.firstWhere(
      (item) => item.product.id == productId,
    );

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
                        '${invoice.customer.name} • ${productItem.quantity.toInt()} units',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.onSurfaceVariant,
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
                      '₹${productItem.totalAmount.toStringAsFixed(2)}',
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
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radius8),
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

  void _editProduct(BuildContext context, Product product) {
    showDialog(
      context: context,
      builder: (context) => AddProductModal(product: product),
    );
  }

  void _handleMenuAction(
      BuildContext context, String action, Product product, WidgetRef ref) {
    if (action == 'delete') {
      _showDeleteDialog(context, product, ref);
    }
  }

  void _showDeleteDialog(
      BuildContext context, Product product, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Product'),
        content: Text(
          'Are you sure you want to delete "${product.name}"? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _deleteProduct(context, product, ref);
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteProduct(
      BuildContext context, Product product, WidgetRef ref) async {
    try {
      await ref
          .read(productNotifierProvider.notifier)
          .deleteProduct(product.id);

      if (context.mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Product deleted successfully'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting product: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}

