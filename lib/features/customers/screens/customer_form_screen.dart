import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/validators/customer_validator.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/widgets/consistent_card.dart';
import '../../../shared/widgets/progressive_disclosure.dart';
import '../providers/customer_provider.dart';

class CustomerFormScreen extends ConsumerStatefulWidget {
  final Customer? customer;

  const CustomerFormScreen({super.key, this.customer});

  @override
  ConsumerState<CustomerFormScreen> createState() => _CustomerFormScreenState();
}

class _CustomerFormScreenState extends ConsumerState<CustomerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();
  final _notesController = TextEditingController();

  CustomerStatus _status = CustomerStatus.active;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.customer != null) {
      _nameController.text = widget.customer!.name;
      _mobileController.text = widget.customer!.mobile;
      _emailController.text = widget.customer!.email ?? '';
      _notesController.text = widget.customer!.notes ?? '';
      _status = widget.customer!.status;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.customer == null ? 'Add Customer' : 'Edit Customer'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        actions: [
          TextButton(
            onPressed: _saveCustomer,
            child: const Text(
              'Save',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.padding12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ConsistentCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Customer Information'),
                    const SizedBox(height: AppDimensions.spacing12),
                    _buildTextField(
                      controller: _nameController,
                      label: 'Customer Name *',
                      hint: 'Enter customer name',
                      validator: CustomerValidator.validateName,
                      icon: AppIcons.customer,
                    ),
                    const SizedBox(height: AppDimensions.spacing12),
                    _buildTextField(
                      controller: _mobileController,
                      label: 'Mobile Number *',
                      hint: 'Enter mobile number',
                      keyboardType: TextInputType.phone,
                      validator: CustomerValidator.validateMobile,
                      icon: AppIcons.phone,
                    ),
                    const SizedBox(height: AppDimensions.spacing12),
                    _buildTextField(
                      controller: _emailController,
                      label: 'Email (Optional)',
                      hint: 'Enter email address',
                      keyboardType: TextInputType.emailAddress,
                      validator: CustomerValidator.validateEmail,
                      icon: AppIcons.email,
                    ),
                    const SizedBox(height: AppDimensions.spacing12),
                    _buildTextField(
                      controller: _notesController,
                      label: 'Notes (Optional)',
                      hint: 'Enter any additional notes',
                      maxLines: 3,
                      validator: CustomerValidator.validateNotes,
                      icon: AppIcons.notes,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spacing12),
              ConsistentCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Status'),
                    const SizedBox(height: AppDimensions.spacing12),
                    _buildStatusSelector(),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spacing20),
              _buildSaveButton(),
            ],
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
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
    IconData? icon,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon != null ? Icon(
          icon,
          size: AppDimensions.iconSize20,
          color: AppColors.primary,
        ) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        filled: true,
        fillColor: AppColors.surface,
      ),
    );
  }

  Widget _buildStatusSelector() {
    return Row(
      children: [
        Expanded(
          child: _buildStatusOption(
            CustomerStatus.active,
            'Active',
            AppIcons.statusActive,
            AppColors.success,
          ),
        ),
        const SizedBox(width: AppDimensions.spacing8),
        Expanded(
          child: _buildStatusOption(
            CustomerStatus.inactive,
            'Inactive',
            AppIcons.statusInactive,
            AppColors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusOption(
    CustomerStatus status,
    String label,
    IconData icon,
    Color color,
  ) {
    final isSelected = _status == status;
    return GestureDetector(
      onTap: () {
        setState(() {
          _status = status;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.padding12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
          border: Border.all(
            color: isSelected ? color : AppColors.outline,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: AppDimensions.iconSize20,
              color: isSelected ? color : AppColors.grey,
            ),
            const SizedBox(width: AppDimensions.spacing8),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isSelected ? color : AppColors.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                AppIcons.confirm,
                size: AppDimensions.iconSize16,
                color: color,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: ElevatedButton.icon(
        onPressed: _isLoading ? null : _saveCustomer,
        icon: _isLoading
            ? const SizedBox(
                height: AppDimensions.iconSize16,
                width: AppDimensions.iconSize16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.onPrimary),
                ),
              )
            : Icon(
                widget.customer == null ? AppIcons.customerAdd : AppIcons.save,
                size: AppDimensions.iconSize18,
              ),
        label: Text(
          widget.customer == null ? 'Add Customer' : 'Update Customer',
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius8),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.padding16,
            vertical: AppDimensions.padding12,
          ),
        ),
      ),
    );
  }

  void _saveCustomer() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        // Clean and normalize input data
        final cleanName = CustomerValidator.cleanName(_nameController.text);
        final cleanMobile =
            CustomerValidator.cleanMobile(_mobileController.text);
        final cleanEmail = _emailController.text.trim().isEmpty
            ? null
            : CustomerValidator.cleanEmail(_emailController.text);
        final cleanNotes = _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim();

        if (widget.customer == null) {
          // Add new customer
          await ref.read(customerNotifierProvider.notifier).addCustomer(
                name: cleanName,
                mobile: cleanMobile,
                email: cleanEmail,
                notes: cleanNotes,
                status: _status,
              );
        } else {
          // Update existing customer
          final updatedCustomer = widget.customer!.copyWith(
            name: cleanName,
            mobile: cleanMobile,
            email: cleanEmail,
            notes: cleanNotes,
            status: _status,
            updatedAt: DateTime.now(),
          );
          await ref
              .read(customerNotifierProvider.notifier)
              .updateCustomer(updatedCustomer);
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.customer == null
                    ? 'Customer added successfully!'
                    : 'Customer updated successfully!',
              ),
              backgroundColor: AppColors.success,
            ),
          );
          Navigator.of(context).pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }
}

