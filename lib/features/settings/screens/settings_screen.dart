import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import 'company_info_screen.dart';

/// Settings screen for app configuration
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              context,
              'Company',
              [
                _buildSettingItem(
                  context,
                  'Company Information',
                  'Business details, logo, and contact info',
                  Icons.business,
                  () => _navigateToCompanyInfo(context),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing24),
            _buildSection(
              context,
              'Invoice Settings',
              [
                _buildSettingItem(
                  context,
                  'Invoice Numbering',
                  'Configure invoice number format',
                  Icons.format_list_numbered,
                  () => _showComingSoon(context),
                ),
                _buildSettingItem(
                  context,
                  'Default Terms',
                  'Set default payment terms and conditions',
                  Icons.description,
                  () => _showComingSoon(context),
                ),
                _buildSettingItem(
                  context,
                  'Tax Configuration',
                  'Configure tax rates and settings',
                  Icons.calculate,
                  () => _showComingSoon(context),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing24),
            _buildSection(
              context,
              'Data Management',
              [
                _buildSettingItem(
                  context,
                  'Backup Data',
                  'Export and backup your data',
                  Icons.backup,
                  () => _showComingSoon(context),
                ),
                _buildSettingItem(
                  context,
                  'Restore Data',
                  'Import data from backup',
                  Icons.restore,
                  () => _showComingSoon(context),
                ),
                _buildSettingItem(
                  context,
                  'Export Data',
                  'Export to CSV or PDF',
                  Icons.download,
                  () => _showComingSoon(context),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing24),
            _buildSection(
              context,
              'Appearance',
              [
                _buildSettingItem(
                  context,
                  'Theme',
                  'Light or dark mode',
                  Icons.palette,
                  () => _showComingSoon(context),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing24),
            _buildSection(
              context,
              'About',
              [
                _buildInfoItem('Version', '1.0.0'),
                _buildInfoItem('App Name', 'LuxView Billing'),
                _buildInfoItem('Developer', 'LuxView Team'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: AppDimensions.padding8, bottom: AppDimensions.padding12),
          child: Text(
            title,
            style: AppTextStyles.titleSmall.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Card(
          elevation: AppDimensions.cardElevation,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.padding8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
              ),
              child: Icon(icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(width: AppDimensions.spacing16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacing4),
                  Text(
                    subtitle,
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
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToCompanyInfo(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CompanyInfoScreen(),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Feature coming soon'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}


