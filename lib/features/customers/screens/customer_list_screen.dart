import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_icons.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/widgets/consistent_card.dart';
import '../../../shared/widgets/progressive_disclosure.dart';
import '../providers/customer_provider.dart';
import 'customer_form_screen.dart';
import 'contact_import_screen.dart';
import 'customer_detail_screen.dart';

/// Customer list screen for managing customers
class CustomerListScreen extends ConsumerWidget {
  const CustomerListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customersAsync = ref.watch(customerNotifierProvider);
    final searchQuery = ref.watch(customerSearchProvider);
    final filteredCustomers = ref.watch(filteredCustomersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customers'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        actions: [
          IconButton(
            icon: Icon(
              AppIcons.contact,
              size: AppDimensions.iconSize20,
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ContactImportScreen(),
                ),
              );
            },
            tooltip: 'Import from Contacts',
          ),
          IconButton(
            icon: Icon(
              AppIcons.customerAdd,
              size: AppDimensions.iconSize20,
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const CustomerFormScreen(),
                ),
              );
            },
            tooltip: 'Add Customer',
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
                ref.read(customerSearchProvider.notifier).state = value;
              },
              decoration: InputDecoration(
                hintText: 'Search customers...',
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
                          ref.read(customerSearchProvider.notifier).state = '';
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

          // Customer list
          Expanded(
            child: _buildCustomerList(context, ref, customersAsync, filteredCustomers),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerList(BuildContext context, WidgetRef ref,
      AsyncValue<List<Customer>> customersAsync, List<Customer> filteredCustomers) {
    return customersAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: AppColors.error),
            const SizedBox(height: AppDimensions.spacing16),
            Text('Error loading customers: $error'),
            const SizedBox(height: AppDimensions.spacing16),
            ElevatedButton(
              onPressed: () =>
                  ref.read(customerNotifierProvider.notifier).refresh(),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
      data: (customers) {
        if (filteredCustomers.isEmpty) {
          return _buildEmptyState(context);
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.padding12),
          itemCount: filteredCustomers.length,
          itemBuilder: (context, index) {
            final customer = filteredCustomers[index];
            return _buildCustomerCard(context, customer);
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
            AppIcons.customers,
            size: AppDimensions.iconSize48,
            color: AppColors.grey,
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Text(
            'No customers yet',
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            'Add your first customer to get started',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.grey,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing20),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppDimensions.spacing8,
            runSpacing: AppDimensions.spacing8,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ContactImportScreen(),
                    ),
                  );
                },
                icon: Icon(
                  AppIcons.contact,
                  size: AppDimensions.iconSize18,
                ),
                label: const Text('Import Contacts'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.padding16,
                    vertical: AppDimensions.padding12,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const CustomerFormScreen(),
                    ),
                  );
                },
                icon: Icon(
                  AppIcons.customerAdd,
                  size: AppDimensions.iconSize18,
                ),
                label: const Text('Add Manually'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.padding16,
                    vertical: AppDimensions.padding12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerCard(BuildContext context, Customer customer) {
    return ConsistentCard(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) =>
                CustomerDetailScreen(customerId: customer.id),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primary,
                child: Text(
                  customer.name.isNotEmpty
                      ? customer.name[0].toUpperCase()
                      : '?',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.spacing10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.name,
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacing2),
                    Text(
                      customer.mobile,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusChip(customer.statusDisplayName),
            ],
          ),
          if (customer.email != null && customer.email!.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.spacing8),
            Row(
              children: [
                Icon(
                  AppIcons.email,
                  size: AppDimensions.iconSize16,
                  color: AppColors.onSurfaceVariant,
                ),
                const SizedBox(width: AppDimensions.spacing6),
                Expanded(
                  child: Text(
                    customer.email!,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: AppDimensions.spacing8),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  'Invoices',
                  customer.totalInvoices.toString(),
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  'Total Amount',
                  customer.formattedTotalAmount,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    IconData icon;
    switch (status.toLowerCase()) {
      case 'active':
        color = AppColors.success;
        icon = AppIcons.statusActive;
        break;
      case 'inactive':
        color = AppColors.grey;
        icon = AppIcons.statusInactive;
        break;
      case 'suspended':
        color = AppColors.warning;
        icon = AppIcons.statusWarning;
        break;
      default:
        color = AppColors.grey;
        icon = AppIcons.statusInactive;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.padding6,
        vertical: AppDimensions.padding2,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: AppDimensions.iconSize12,
            color: color,
          ),
          const SizedBox(width: AppDimensions.spacing2),
          Text(
            status,
            style: AppTextStyles.labelSmall.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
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
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
