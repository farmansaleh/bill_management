import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/models/invoice.dart';
import '../../invoices/providers/invoice_provider.dart';
import '../../invoices/screens/invoice_form_screen.dart';
import '../../customers/widgets/add_customer_modal.dart';
import '../../products/widgets/add_product_modal.dart';
import '../../navigation/providers/navigation_provider.dart';

/// Dashboard screen for LuxView billing application
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('LuxView Billing'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        centerTitle: false,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome section
            _buildWelcomeSection(context),
            
            const SizedBox(height: AppDimensions.spacing32),
            
            // Quick Actions
            _buildQuickActions(context, ref),
            
            const SizedBox(height: AppDimensions.spacing32),
            
            // Recent Invoices
            _buildRecentInvoices(context, ref),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to invoice creation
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
  }

  Widget _buildWelcomeSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.padding24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryLight],
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome to LuxView',
            style: AppTextStyles.headlineMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            'Aluminum Fabrication Billing System',
            style: AppTextStyles.bodyLarge.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Text(
            'Manage your business efficiently',
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: AppTextStyles.headlineSmall.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppDimensions.spacing20),
        Row(
          children: [
            Expanded(
              child: _buildSimpleActionButton(
                context,
                ref,
                'Create Invoice',
                Icons.receipt_long,
                AppColors.secondary,
                () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const InvoiceFormScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: AppDimensions.spacing12),
            Expanded(
              child: _buildSimpleActionButton(
                context,
                ref,
                'Add Customer',
                Icons.person_add,
                AppColors.accent,
                () {
                  showDialog(
                    context: context,
                    builder: (context) => const AddCustomerModal(),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacing12),
        Row(
          children: [
            Expanded(
              child: _buildSimpleActionButton(
                context,
                ref,
                'Add Product',
                Icons.add_box,
                AppColors.supporting,
                () {
                  showDialog(
                    context: context,
                    builder: (context) => const AddProductModal(),
                  );
                },
              ),
            ),
            const SizedBox(width: AppDimensions.spacing12),
            Expanded(
              child: _buildSimpleActionButton(
                context,
                ref,
                'View Invoices',
                Icons.list_alt,
                AppColors.primary,
                () {
                  ref.read(navigationIndexProvider.notifier).state = NavigationIndex.invoices;
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSimpleActionButton(
    BuildContext context,
    WidgetRef ref,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Container(
      height: 70, // Increased from 60 to prevent text wrapping
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        border: Border.all(color: color.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.padding12), // Reduced padding
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppDimensions.padding8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppDimensions.radius8),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 22, // Slightly larger icon
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing8), // Reduced spacing
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.bodyMedium.copyWith( // Changed from titleSmall to bodyMedium
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                    maxLines: 2, // Allow 2 lines if needed
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing4),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.grey,
                  size: 14, // Slightly smaller arrow
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentInvoices(BuildContext context, WidgetRef ref) {
    final invoicesAsync = ref.watch(invoiceNotifierProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Recent Invoices',
              style: AppTextStyles.headlineSmall.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                ref.read(navigationIndexProvider.notifier).state = NavigationIndex.invoices;
              },
              child: Text(
                'View All',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacing16),
        Container(
          height: 300,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.radius12),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: invoicesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(
              child: Text(
                'Error loading invoices',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.error),
              ),
            ),
            data: (invoices) {
              if (invoices.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.receipt_outlined,
                        size: 48,
                        color: AppColors.grey,
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      Text(
                        'No invoices yet',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              }

              // Get the latest 5 invoices
              final recentInvoices = invoices.take(5).toList();

              return Scrollbar(
                controller: _scrollController,
                thumbVisibility: true,
                trackVisibility: true,
                child: ListView.separated(
                  controller: _scrollController,
                  padding: EdgeInsets.zero,
                  itemCount: recentInvoices.length,
                  separatorBuilder: (context, index) => _buildDivider(),
                  itemBuilder: (context, index) {
                    final invoice = recentInvoices[index];
                    return _buildInvoiceItemFromModel(context, invoice);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildInvoiceItemFromModel(BuildContext context, Invoice invoice) {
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

    return Padding(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radius8),
            ),
            child: const Icon(
              Icons.receipt_long,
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
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacing4),
                Text(
                  invoice.customer.name,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.greyDark,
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
                  color: AppColors.primary,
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
    );
  }

  Widget _buildInvoiceItem(
    BuildContext context,
    String invoiceNumber,
    String customerName,
    String amount,
    String status,
    String time,
    Color statusColor,
  ) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radius8),
            ),
            child: const Icon(
              Icons.receipt_long,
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
                  invoiceNumber,
                  style: AppTextStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacing4),
                Text(
                  customerName,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.greyDark,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: AppTextStyles.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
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
                  status,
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
    );
  }

  Widget _buildDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppDimensions.padding16),
      height: 1,
      color: AppColors.outline,
    );
  }
}