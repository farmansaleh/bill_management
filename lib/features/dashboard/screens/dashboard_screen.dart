import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_icons.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/widgets/consistent_card.dart';
import '../../../shared/widgets/progressive_disclosure.dart';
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
        title: const Text('LuxView Window System'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        centerTitle: false,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.padding12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome section
            _buildWelcomeSection(context),

            const SizedBox(height: AppDimensions.spacing20),

            // Quick Actions
            _buildQuickActions(context, ref),

            const SizedBox(height: AppDimensions.spacing20),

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
    return ConsistentCard(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      backgroundColor: AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                AppIcons.business,
                size: AppDimensions.iconSize24,
                color: Colors.white,
              ),
              const SizedBox(width: AppDimensions.spacing8),
              Expanded(
                child: Text(
                  'Welcome to LuxView Window System',
                  style: AppTextStyles.headlineMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing6),
          Text(
            'Aluminium fabrication billing system',
            style: AppTextStyles.bodyLarge.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: AppDimensions.spacing8),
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
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppDimensions.spacing12),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                ref,
                'Create Invoice',
                AppIcons.invoiceAdd,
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
            const SizedBox(width: AppDimensions.spacing8),
            Expanded(
              child: _buildActionCard(
                context,
                ref,
                'Add Customer',
                AppIcons.customerAdd,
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
        const SizedBox(height: AppDimensions.spacing8),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                ref,
                'Add Product',
                AppIcons.productAdd,
                AppColors.supporting,
                () {
                  showDialog(
                    context: context,
                    builder: (context) => const AddProductModal(),
                  );
                },
              ),
            ),
            const SizedBox(width: AppDimensions.spacing8),
            Expanded(
              child: _buildActionCard(
                context,
                ref,
                'View Invoices',
                AppIcons.invoices,
                AppColors.primary,
                () {
                  ref.read(navigationIndexProvider.notifier).state =
                      NavigationIndex.invoices;
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    WidgetRef ref,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return ActionCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.padding6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radius8),
            ),
            child: Icon(
              icon,
              color: color,
              size: AppDimensions.iconSize20,
            ),
          ),
          const SizedBox(width: AppDimensions.spacing8),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Icon(
            AppIcons.right,
            color: AppColors.grey,
            size: AppDimensions.iconSize16,
          ),
        ],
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
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                ref.read(navigationIndexProvider.notifier).state =
                    NavigationIndex.invoices;
              },
              icon: Icon(
                AppIcons.right,
                size: AppDimensions.iconSize16,
                color: AppColors.primary,
              ),
              label: Text(
                'View All',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacing12),
        ConsistentCard(
          child: SizedBox(
            height: 280,
            child: invoicesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      AppIcons.statusError,
                      size: AppDimensions.iconSize32,
                      color: AppColors.error,
                    ),
                    const SizedBox(height: AppDimensions.spacing8),
                    Text(
                      'Error loading invoices',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.error,
                      ),
                    ),
                  ],
                ),
              ),
              data: (invoices) {
                if (invoices.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          AppIcons.invoices,
                          size: AppDimensions.iconSize40,
                          color: AppColors.grey,
                        ),
                        const SizedBox(height: AppDimensions.spacing12),
                        Text(
                          'No invoices yet',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                        const SizedBox(height: AppDimensions.spacing8),
                        Text(
                          'Create your first invoice to get started',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // Get the latest 5 invoices
                final recentInvoices = invoices.take(5).toList();

                return ListView.separated(
                  controller: _scrollController,
                  padding: EdgeInsets.zero,
                  itemCount: recentInvoices.length,
                  separatorBuilder: (context, index) => const Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.outline,
                  ),
                  itemBuilder: (context, index) {
                    final invoice = recentInvoices[index];
                    return _buildInvoiceItemFromModel(context, invoice);
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInvoiceItemFromModel(BuildContext context, Invoice invoice) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.padding12,
        vertical: AppDimensions.padding8,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radius8),
            ),
            child: Icon(
              AppIcons.invoices,
              color: AppColors.primary,
              size: AppDimensions.iconSize18,
            ),
          ),
          const SizedBox(width: AppDimensions.spacing10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  invoice.formattedInvoiceNumber,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacing2),
                Text(
                  invoice.customer.name,
                  style: AppTextStyles.bodySmall.copyWith(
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
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppDimensions.spacing2),
              Text(
                invoice.formattedIssueDate,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.greyDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

}
