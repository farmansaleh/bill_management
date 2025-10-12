import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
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
        icon: Icons.dashboard,
        activeIcon: Icons.dashboard,
        label: 'Dashboard',
      ),
      NavigationItem(
        icon: Icons.people_outline,
        activeIcon: Icons.people,
        label: 'Customers',
      ),
      NavigationItem(
        icon: Icons.inventory_2_outlined,
        activeIcon: Icons.inventory_2,
        label: 'Products',
      ),
      NavigationItem(
        icon: Icons.receipt_outlined,
        activeIcon: Icons.receipt,
        label: 'Invoices',
      ),
      NavigationItem(
        icon: Icons.bar_chart_outlined,
        activeIcon: Icons.bar_chart,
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
              horizontal: AppDimensions.padding12,
              vertical: AppDimensions.padding8, // Reduced padding
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: navigationItems.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isSelected =
                    currentIndex == index; // currentIndex is already an int

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      ref.read(navigationIndexProvider.notifier).state =
                          index; // Just set the int index
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppDimensions.padding8,
                        horizontal: AppDimensions
                            .padding8, // Reduced horizontal padding
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary
                                .withOpacity(0.08) // More subtle background
                            : Colors.transparent,
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radius8),
                        // Add top border for active tab
                        border: isSelected
                            ? Border(
                                top: BorderSide(
                                  color: AppColors.primary,
                                  width: 3,
                                ),
                              )
                            : null,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isSelected ? item.activeIcon : item.icon,
                            color:
                                isSelected ? AppColors.primary : AppColors.grey,
                            size: 24,
                          ),
                          const SizedBox(
                              height:
                                  AppDimensions.spacing4), // Reduced spacing
                          Text(
                            item.label,
                            style: TextStyle(
                              // Smaller text style
                              fontSize: 11, // Reduced from default labelSmall
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.grey,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500, // Bolder when selected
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
