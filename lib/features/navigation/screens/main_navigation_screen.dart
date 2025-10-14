import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_icons.dart';
import '../../dashboard/screens/dashboard_screen.dart';
import '../../customers/screens/customer_list_screen.dart';
import '../../products/screens/product_list_screen.dart';
import '../../invoices/screens/invoice_list_screen.dart';
import '../../reports/screens/reports_screen.dart';
import '../providers/navigation_provider.dart';

/// Main navigation screen with persistent bottom navigation
class MainNavigationScreen extends ConsumerWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationIndexProvider); // This is an int

    final List<Widget> screens = [
      const DashboardScreen(),
      const CustomerListScreen(),
      const ProductListScreen(),
      const InvoiceListScreen(),
      const ReportsScreen(),
    ];

    final List<NavigationItem> navigationItems = [
      NavigationItem(
        icon: AppIcons.dashboard,
        activeIcon: AppIcons.dashboardFilled,
        label: 'Dashboard',
      ),
      NavigationItem(
        icon: AppIcons.customers,
        activeIcon: AppIcons.customersFilled,
        label: 'Customers',
      ),
      NavigationItem(
        icon: AppIcons.products,
        activeIcon: AppIcons.productsFilled,
        label: 'Products',
      ),
      NavigationItem(
        icon: AppIcons.invoices,
        activeIcon: AppIcons.invoicesFilled,
        label: 'Invoices',
      ),
      NavigationItem(
        icon: AppIcons.reports,
        activeIcon: AppIcons.reportsFilled,
        label: 'Reports',
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.padding8,
              vertical: AppDimensions.padding6,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: navigationItems.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isSelected = currentIndex == index;

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      ref.read(navigationIndexProvider.notifier).state = index;
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppDimensions.padding6,
                        horizontal: AppDimensions.padding6,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary.withOpacity(0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(AppDimensions.radius8),
                        border: isSelected
                            ? Border(
                                top: BorderSide(
                                  color: AppColors.primary,
                                  width: 2,
                                ),
                              )
                            : null,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isSelected ? item.activeIcon : item.icon,
                            color: isSelected ? AppColors.primary : AppColors.grey,
                            size: AppDimensions.iconSize20,
                          ),
                          const SizedBox(height: AppDimensions.spacing2),
                          Text(
                            item.label,
                            style: TextStyle(
                              fontSize: 10,
                              color: isSelected ? AppColors.primary : AppColors.grey,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class NavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  NavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}
