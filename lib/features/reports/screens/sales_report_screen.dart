import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/utils/number_utils.dart';
import '../../../core/utils/date_utils.dart';
import '../providers/reports_provider.dart';
import '../../invoices/providers/invoice_provider.dart';
import '../../../shared/models/invoice.dart';

/// Sales report screen with period filtering
class SalesReportScreen extends ConsumerStatefulWidget {
  const SalesReportScreen({super.key});

  @override
  ConsumerState<SalesReportScreen> createState() => _SalesReportScreenState();
}

class _SalesReportScreenState extends ConsumerState<SalesReportScreen> {
  String _selectedPeriod = 'This Month';
  final List<String> _periods = [
    'Today',
    'This Week',
    'This Month',
    'This Year',
    'Last Month',
    'Last Year',
  ];

  DateRange _getDateRange() {
    switch (_selectedPeriod) {
      case 'Today':
        return DateRange.today();
      case 'This Week':
        return DateRange.thisWeek();
      case 'This Month':
        return DateRange.thisMonth();
      case 'This Year':
        return DateRange.thisYear();
      case 'Last Month':
        return DateRange.lastMonth();
      case 'Last Year':
        return DateRange.lastYear();
      default:
        return DateRange.thisMonth();
    }
  }

  List<Invoice> _getFilteredInvoices(List<Invoice> allInvoices) {
    final dateRange = _getDateRange();
    return allInvoices.where((invoice) {
      return invoice.issueDate.isAfter(dateRange.start) &&
             invoice.issueDate.isBefore(dateRange.end);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final invoicesAsync = ref.watch(invoiceNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales Report'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
      ),
      body: invoicesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (allInvoices) {
          final filteredInvoices = _getFilteredInvoices(allInvoices);
          final report = SalesReport.calculate(filteredInvoices);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.padding16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPeriodSelector(),
                const SizedBox(height: AppDimensions.spacing24),
                _buildSalesSummary(report),
                const SizedBox(height: AppDimensions.spacing24),
                _buildRevenueBreakdown(filteredInvoices),
                const SizedBox(height: AppDimensions.spacing24),
                _buildTopCustomers(filteredInvoices),
                const SizedBox(height: AppDimensions.spacing24),
                _buildRecentInvoices(filteredInvoices),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPeriodSelector() {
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
              'Select Period',
              style: AppTextStyles.titleSmall.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing12),
            Wrap(
              spacing: AppDimensions.spacing8,
              runSpacing: AppDimensions.spacing8,
              children: _periods.map((period) {
                final isSelected = period == _selectedPeriod;
                return FilterChip(
                  label: Text(period),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedPeriod = period;
                      });
                    }
                  },
                  selectedColor: AppColors.primaryContainer,
                  checkmarkColor: AppColors.primary,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSalesSummary(SalesReport report) {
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
            colors: [AppColors.success, AppColors.success.withOpacity(0.7)],
          ),
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.trending_up, color: Colors.white, size: 32),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: Text(
                    'Total Sales',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing12),
            Text(
              AppNumberUtils.formatCurrency(report.totalSales),
              style: AppTextStyles.headlineLarge.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing20),
            const Divider(color: Colors.white38),
            const SizedBox(height: AppDimensions.spacing16),
            Row(
              children: [
                Expanded(
                  child: _buildSummaryStat(
                    'Invoices',
                    report.invoiceCount.toString(),
                  ),
                ),
                Expanded(
                  child: _buildSummaryStat(
                    'Average',
                    AppNumberUtils.formatCurrency(report.averageValue),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryStat(String label, String value) {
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

  Widget _buildRevenueBreakdown(List<Invoice> invoices) {
    final paidCount = invoices.where((i) => i.paymentStatus == PaymentStatus.paid).length;
    final pendingCount = invoices.where((i) => i.paymentStatus == PaymentStatus.pending).length;
    final overdueCount = invoices.where((i) => i.isOverdue && i.paymentStatus != PaymentStatus.paid).length;

    final paidRevenue = invoices
        .where((i) => i.paymentStatus == PaymentStatus.paid)
        .fold(0.0, (sum, i) => sum + i.totalAmount);
    final pendingRevenue = invoices
        .where((i) => i.paymentStatus == PaymentStatus.pending)
        .fold(0.0, (sum, i) => sum + i.totalAmount);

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
              'Revenue Breakdown',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildBreakdownItem(
              'Paid',
              '$paidCount invoices',
              AppNumberUtils.formatCurrency(paidRevenue),
              AppColors.success,
            ),
            const Divider(),
            _buildBreakdownItem(
              'Pending',
              '$pendingCount invoices',
              AppNumberUtils.formatCurrency(pendingRevenue),
              AppColors.warning,
            ),
            if (overdueCount > 0) ...[
              const Divider(),
              _buildBreakdownItem(
                'Overdue',
                '$overdueCount invoices',
                'Action Required',
                AppColors.error,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBreakdownItem(String label, String count, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.padding8),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppDimensions.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  count,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            value,
            style: AppTextStyles.titleSmall.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopCustomers(List<Invoice> invoices) {
    // Group invoices by customer and calculate totals
    final customerTotals = <String, double>{};
    final customerNames = <String, String>{};
    
    for (final invoice in invoices) {
      if (invoice.paymentStatus == PaymentStatus.paid) {
        final customerId = invoice.customer.id;
        customerTotals[customerId] = (customerTotals[customerId] ?? 0) + invoice.totalAmount;
        customerNames[customerId] = invoice.customer.name;
      }
    }

    // Sort and get top 5
    final sortedCustomers = customerTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topCustomers = sortedCustomers.take(5).toList();

    if (topCustomers.isEmpty) {
      return const SizedBox.shrink();
    }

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
              'Top Customers',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            ...topCustomers.map((entry) => Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.padding12),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Text(
                      customerNames[entry.key]![0].toUpperCase(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacing12),
                  Expanded(
                    child: Text(
                      customerNames[entry.key]!,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    AppNumberUtils.formatCurrency(entry.value),
                    style: AppTextStyles.titleSmall.copyWith(
                      color: AppColors.success,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentInvoices(List<Invoice> invoices) {
    final recentInvoices = invoices.take(5).toList();

    if (recentInvoices.isEmpty) {
      return const SizedBox.shrink();
    }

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
              'Recent Invoices',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            ...recentInvoices.map((invoice) => Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.padding12),
              child: Row(
                children: [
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
                        Text(
                          '${invoice.customer.name} • ${AppDateUtils.formatDate(invoice.issueDate)}',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    invoice.formattedTotalAmount,
                    style: AppTextStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}


