import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/utils/number_utils.dart';
import '../../../shared/widgets/consistent_card.dart';
import '../../../shared/widgets/progressive_disclosure.dart';
import '../providers/reports_provider.dart';
import 'sales_report_screen.dart';

/// Reports dashboard screen
class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(reportStatsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports & Analytics'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.padding12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOverviewSection(stats),
            const SizedBox(height: AppDimensions.spacing16),
            _buildQuickStats(stats),
            const SizedBox(height: AppDimensions.spacing16),
            _buildReportCategories(context),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewSection(ReportStats stats) {
    return ConsistentCard(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      backgroundColor: AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                AppIcons.analytics,
                size: AppDimensions.iconSize24,
                color: Colors.white,
              ),
              const SizedBox(width: AppDimensions.spacing8),
              Text(
                'Total Revenue',
                style: AppTextStyles.titleMedium.copyWith(
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            AppNumberUtils.formatCurrency(stats.totalRevenue),
            style: AppTextStyles.headlineLarge.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Row(
            children: [
              Expanded(
                child: _buildOverviewStat(
                  'Invoices',
                  stats.totalInvoices.toString(),
                  AppIcons.invoices,
                ),
              ),
              Expanded(
                child: _buildOverviewStat(
                  'Paid',
                  stats.paidInvoices.toString(),
                  AppIcons.paymentPaid,
                ),
              ),
              Expanded(
                child: _buildOverviewStat(
                  'Pending',
                  stats.pendingInvoices.toString(),
                  AppIcons.paymentPending,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewStat(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: AppDimensions.iconSize16,
              color: Colors.white.withOpacity(0.8),
            ),
            const SizedBox(width: AppDimensions.spacing4),
            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.white.withOpacity(0.8),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacing4),
        Text(
          value,
          style: AppTextStyles.titleLarge.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickStats(ReportStats stats) {
    return ConsistentCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                AppIcons.chart,
                size: AppDimensions.iconSize20,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppDimensions.spacing8),
              Text(
                'Quick Stats',
                style: AppTextStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Avg Invoice',
                  value: AppNumberUtils.formatCurrency(stats.averageInvoiceValue),
                  icon: AppIcons.invoices,
                  iconColor: AppColors.info,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing8),
              Expanded(
                child: StatCard(
                  title: 'Pending',
                  value: AppNumberUtils.formatCurrency(stats.pendingRevenue),
                  icon: AppIcons.paymentPending,
                  iconColor: AppColors.warning,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Customers',
                  value: '${stats.activeCustomers}/${stats.totalCustomers}',
                  icon: AppIcons.customers,
                  iconColor: AppColors.success,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing8),
              Expanded(
                child: StatCard(
                  title: 'Products',
                  value: stats.totalProducts.toString(),
                  icon: AppIcons.products,
                  iconColor: AppColors.secondary,
                ),
              ),
            ],
          ),
          if (stats.overdueInvoices > 0) ...[
            const SizedBox(height: AppDimensions.spacing8),
            StatCard(
              title: 'Overdue Invoices',
              value: stats.overdueInvoices.toString(),
              icon: AppIcons.statusWarning,
              iconColor: AppColors.error,
            ),
          ],
        ],
      ),
    );
  }


  Widget _buildReportCategories(BuildContext context) {
    return ConsistentCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                AppIcons.analytics,
                size: AppDimensions.iconSize20,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppDimensions.spacing8),
              Text(
                'Detailed Reports',
                style: AppTextStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          _buildReportCard(
            context,
            'Sales Report',
            'View sales performance and trends',
            AppIcons.chart,
            AppColors.success,
            () => _navigateToSalesReport(context),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          _buildReportCard(
            context,
            'Customer Analytics',
            'Analyze customer behavior and trends',
            AppIcons.customers,
            AppColors.info,
            () => _showComingSoon(context),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          _buildReportCard(
            context,
            'Product Performance',
            'Track product usage and revenue',
            AppIcons.products,
            AppColors.secondary,
            () => _showComingSoon(context),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          _buildReportCard(
            context,
            'Financial Summary',
            'Comprehensive financial overview',
            AppIcons.business,
            AppColors.primary,
            () => _showComingSoon(context),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return ActionCard(
      onTap: onTap,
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
              size: AppDimensions.iconSize20,
            ),
          ),
          const SizedBox(width: AppDimensions.spacing10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacing2),
                Text(
                  description,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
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

  void _navigateToSalesReport(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const SalesReportScreen(),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('This report is coming soon'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}


