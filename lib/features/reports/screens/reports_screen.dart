import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/utils/number_utils.dart';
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
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOverviewSection(stats),
            const SizedBox(height: AppDimensions.spacing24),
            _buildQuickStats(stats),
            const SizedBox(height: AppDimensions.spacing24),
            _buildReportCategories(context),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewSection(ReportStats stats) {
    return Card(
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.padding20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryLight],
          ),
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Total Revenue',
              style: AppTextStyles.titleMedium.copyWith(
                color: Colors.white.withOpacity(0.9),
              ),
            ),
            const SizedBox(height: AppDimensions.spacing8),
            Text(
              AppNumberUtils.formatCurrency(stats.totalRevenue),
              style: AppTextStyles.headlineLarge.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Row(
              children: [
                Expanded(
                  child: _buildOverviewStat(
                    'Invoices',
                    stats.totalInvoices.toString(),
                  ),
                ),
                Expanded(
                  child: _buildOverviewStat(
                    'Paid',
                    stats.paidInvoices.toString(),
                  ),
                ),
                Expanded(
                  child: _buildOverviewStat(
                    'Pending',
                    stats.pendingInvoices.toString(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: Colors.white.withOpacity(0.8),
          ),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Stats',
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.spacing16),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                'Avg Invoice',
                AppNumberUtils.formatCurrency(stats.averageInvoiceValue),
                Icons.receipt_long,
                AppColors.info,
              ),
            ),
            const SizedBox(width: AppDimensions.spacing12),
            Expanded(
              child: _buildStatCard(
                'Pending',
                AppNumberUtils.formatCurrency(stats.pendingRevenue),
                Icons.schedule,
                AppColors.warning,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacing12),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                'Customers',
                '${stats.activeCustomers}/${stats.totalCustomers}',
                Icons.people,
                AppColors.success,
              ),
            ),
            const SizedBox(width: AppDimensions.spacing12),
            Expanded(
              child: _buildStatCard(
                'Products',
                stats.totalProducts.toString(),
                Icons.inventory,
                AppColors.secondary,
              ),
            ),
          ],
        ),
        if (stats.overdueInvoices > 0) ...[
          const SizedBox(height: AppDimensions.spacing12),
          _buildStatCard(
            'Overdue Invoices',
            stats.overdueInvoices.toString(),
            Icons.warning,
            AppColors.error,
            isExpanded: true,
          ),
        ],
      ],
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color, {
    bool isExpanded = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: AppDimensions.spacing12),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing4),
          Text(
            value,
            style: AppTextStyles.titleLarge.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCategories(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Detailed Reports',
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.spacing16),
        _buildReportCard(
          context,
          'Sales Report',
          'View sales performance and trends',
          Icons.trending_up,
          AppColors.success,
          () => _navigateToSalesReport(context),
        ),
        const SizedBox(height: AppDimensions.spacing12),
        _buildReportCard(
          context,
          'Customer Analytics',
          'Analyze customer behavior and trends',
          Icons.people_alt,
          AppColors.info,
          () => _showComingSoon(context),
        ),
        const SizedBox(height: AppDimensions.spacing12),
        _buildReportCard(
          context,
          'Product Performance',
          'Track product usage and revenue',
          Icons.inventory_2,
          AppColors.secondary,
          () => _showComingSoon(context),
        ),
        const SizedBox(height: AppDimensions.spacing12),
        _buildReportCard(
          context,
          'Financial Summary',
          'Comprehensive financial overview',
          Icons.account_balance,
          AppColors.primary,
          () => _showComingSoon(context),
        ),
      ],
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
    return Card(
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.padding16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.padding12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(width: AppDimensions.spacing16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.titleMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacing4),
                    Text(
                      description,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.onSurfaceVariant,
              ),
            ],
          ),
        ),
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


