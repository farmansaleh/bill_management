import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/models/company.dart';
import '../providers/company_provider.dart';

/// Company information screen for managing business details
class CompanyInfoScreen extends ConsumerStatefulWidget {
  const CompanyInfoScreen({super.key});

  @override
  ConsumerState<CompanyInfoScreen> createState() => _CompanyInfoScreenState();
}

class _CompanyInfoScreenState extends ConsumerState<CompanyInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _legalNameController = TextEditingController();
  final _taglineController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _countryController = TextEditingController();
  final _taxIdController = TextEditingController();
  final _defaultTaxRateController = TextEditingController();
  final _defaultPaymentTermsController = TextEditingController();
  final _termsController = TextEditingController();

  bool _isSaving = false;
  Company? _existingCompany;

  @override
  void initState() {
    super.initState();
    // Load company info after the frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCompanyInfo();
    });
  }

  @override
  void dispose() {
    // Dispose all controllers to prevent memory leaks
    _nameController.dispose();
    _legalNameController.dispose();
    _taglineController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    _countryController.dispose();
    _taxIdController.dispose();
    _defaultTaxRateController.dispose();
    _defaultPaymentTermsController.dispose();
    _termsController.dispose();
    super.dispose();
  }

  void _loadCompanyInfo() {
    final companyAsync = ref.read(companyNotifierProvider);
    companyAsync.whenData((company) {
      if (mounted && company != null) {
        setState(() {
          _existingCompany = company;
          _nameController.text = company.name ?? '';
          _legalNameController.text = company.legalName ?? '';
          _taglineController.text = company.tagline ?? '';
          _emailController.text = company.email ?? '';
          _phoneController.text = company.phone ?? '';
          _addressController.text = company.address ?? '';
          _cityController.text = company.city ?? '';
          _stateController.text = company.state ?? '';
          _zipCodeController.text = company.zipCode ?? '';
          _countryController.text = company.country ?? '';
          _taxIdController.text = company.taxId ?? '';
          _defaultTaxRateController.text = company.defaultTaxRate?.toString() ?? '0.0';
          _defaultPaymentTermsController.text = company.defaultPaymentTerms?.toString() ?? '30';
          _termsController.text = company.termsAndConditions ?? '';
        });
      }
    });
  }

  Future<void> _saveCompanyInfo() async {
    if (_formKey.currentState?.validate() != true || _existingCompany == null) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final company = _existingCompany!.copyWith(
        name: _nameController.text.trim(),
        legalName: _legalNameController.text.trim().isEmpty ? null : _legalNameController.text.trim(),
        tagline: _taglineController.text.trim().isEmpty ? null : _taglineController.text.trim(),
        email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
        phone: _phoneController.text.trim().isEmpty ? null : _phoneController.text.trim(),
        address: _addressController.text.trim().isEmpty ? null : _addressController.text.trim(),
        city: _cityController.text.trim().isEmpty ? null : _cityController.text.trim(),
        state: _stateController.text.trim().isEmpty ? null : _stateController.text.trim(),
        zipCode: _zipCodeController.text.trim().isEmpty ? null : _zipCodeController.text.trim(),
        country: _countryController.text.trim().isEmpty ? null : _countryController.text.trim(),
        taxId: _taxIdController.text.trim().isEmpty ? null : _taxIdController.text.trim(),
        defaultTaxRate: double.tryParse(_defaultTaxRateController.text) ?? 0.0,
        defaultPaymentTerms: int.tryParse(_defaultPaymentTermsController.text) ?? 30,
        termsAndConditions: _termsController.text.trim().isEmpty ? null : _termsController.text.trim(),
        updatedAt: DateTime.now(),
      );

      await ref.read(companyNotifierProvider.notifier).updateCompany(company);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Company information saved successfully'),
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final companyAsync = ref.watch(companyNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Company Information'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        actions: [
          IconButton(
            icon: _isSaving
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.check),
            onPressed: _isSaving ? null : _saveCompanyInfo,
            tooltip: 'Save',
          ),
        ],
      ),
      body: companyAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (_) => SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.padding16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('Basic Information'),
                const SizedBox(height: AppDimensions.spacing16),
                _buildTextField(
                  controller: _nameController,
                  label: 'Company Name *',
                  hint: 'Enter company name',
                  icon: Icons.business,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Company name is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppDimensions.spacing16),
                _buildTextField(
                  controller: _legalNameController,
                  label: 'Legal Name',
                  hint: 'Full legal business name',
                  icon: Icons.account_balance,
                ),
                const SizedBox(height: AppDimensions.spacing16),
                _buildTextField(
                  controller: _taglineController,
                  label: 'Tagline/Slogan',
                  hint: 'Business tagline',
                  icon: Icons.format_quote,
                ),
                const SizedBox(height: AppDimensions.spacing24),
                _buildSectionTitle('Contact Information'),
                const SizedBox(height: AppDimensions.spacing16),
                _buildTextField(
                  controller: _emailController,
                  label: 'Email',
                  hint: 'company@example.com',
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value != null && value.trim().isNotEmpty) {
                      final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                      if (!emailRegExp.hasMatch(value.trim())) {
                        return 'Enter a valid email address';
                      }
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppDimensions.spacing16),
                _buildTextField(
                  controller: _phoneController,
                  label: 'Phone',
                  hint: '+91 12345 67890',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: AppDimensions.spacing24),
                _buildSectionTitle('Address'),
                const SizedBox(height: AppDimensions.spacing16),
                _buildTextField(
                  controller: _addressController,
                  label: 'Street Address',
                  hint: '123 Main Street',
                  icon: Icons.location_on,
                ),
                const SizedBox(height: AppDimensions.spacing16),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _cityController,
                        label: 'City',
                        hint: 'New York',
                        icon: Icons.location_city,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacing12),
                    Expanded(
                      child: _buildTextField(
                        controller: _stateController,
                        label: 'State',
                        hint: 'NY',
                        icon: Icons.map,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spacing16),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _zipCodeController,
                        label: 'ZIP Code',
                        hint: '400001',
                        icon: Icons.markunread_mailbox,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacing12),
                    Expanded(
                      child: _buildTextField(
                        controller: _countryController,
                        label: 'Country',
                        hint: 'India',
                        icon: Icons.public,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spacing24),
                _buildSectionTitle('Tax & Payment Settings'),
                const SizedBox(height: AppDimensions.spacing16),
                _buildTextField(
                  controller: _taxIdController,
                  label: 'Tax ID / GST No.',
                  hint: 'GST Number',
                  icon: Icons.badge,
                ),
                const SizedBox(height: AppDimensions.spacing16),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _defaultTaxRateController,
                        label: 'Default Tax Rate (%)',
                        hint: '18',
                        icon: Icons.percent,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value != null && value.trim().isNotEmpty) {
                            final rate = double.tryParse(value.trim());
                            if (rate == null || rate < 0) {
                              return 'Enter a valid tax rate';
                            }
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacing12),
                    Expanded(
                      child: _buildTextField(
                        controller: _defaultPaymentTermsController,
                        label: 'Payment Terms (Days)',
                        hint: '30',
                        icon: Icons.calendar_month,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value != null && value.trim().isNotEmpty) {
                            final terms = int.tryParse(value.trim());
                            if (terms == null || terms <= 0) {
                              return 'Enter valid payment terms';
                            }
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spacing24),
                _buildSectionTitle('Terms & Conditions'),
                const SizedBox(height: AppDimensions.spacing16),
                _buildTextField(
                  controller: _termsController,
                  label: 'Terms & Conditions',
                  hint: 'Enter default terms and conditions for invoices',
                  icon: Icons.description,
                  maxLines: 4,
                ),
                const SizedBox(height: AppDimensions.spacing32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _saveCompanyInfo,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.onPrimary,
                      padding: const EdgeInsets.all(AppDimensions.padding16),
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text('Save Company Information'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.titleMedium.copyWith(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
          borderSide: const BorderSide(color: AppColors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
      keyboardType: keyboardType,
      validator: validator,
      maxLines: maxLines,
    );
  }
}