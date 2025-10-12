import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/models/customer.dart';
import '../providers/customer_provider.dart';

class AddCustomerModal extends ConsumerStatefulWidget {
  final Customer? customer; // If null, it's adding; if not null, it's editing

  const AddCustomerModal({super.key, this.customer});

  @override
  ConsumerState<AddCustomerModal> createState() => _AddCustomerModalState();
}

class _AddCustomerModalState extends ConsumerState<AddCustomerModal> {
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
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(maxWidth: 500),
        padding: const EdgeInsets.all(AppDimensions.padding24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.person_add,
                  color: AppColors.primary,
                  size: 28,
                ),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.customer == null ? 'Add Customer' : 'Edit Customer',
                        style: AppTextStyles.titleLarge.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        widget.customer == null 
                          ? 'Add a new customer to your system'
                          : 'Update customer information',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            
            const SizedBox(height: AppDimensions.spacing24),
            
            // Form (wrapped in Flexible + SingleChildScrollView for scrollability)
            Flexible(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Name
                      _buildTextField(
                        controller: _nameController,
                        label: 'Customer Name *',
                        hint: 'Enter customer name',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Customer name is required';
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      // Mobile
                      _buildTextField(
                        controller: _mobileController,
                        label: 'Mobile Number *',
                        hint: 'Enter mobile number',
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Mobile number is required';
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      // Email
                      _buildTextField(
                        controller: _emailController,
                        label: 'Email (Optional)',
                        hint: 'Enter email address',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value != null && value.isNotEmpty) {
                            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                              return 'Please enter a valid email';
                            }
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: AppDimensions.spacing16),
                      
                      // Notes
                      _buildTextField(
                        controller: _notesController,
                        label: 'Notes (Optional)',
                        hint: 'Enter any additional notes',
                        maxLines: 3,
                      ),
                      
                      const SizedBox(height: AppDimensions.spacing24),
                      
                      // Status
                      _buildStatusSelector(),
                      
                      const SizedBox(height: AppDimensions.spacing24),
                      
                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.of(context).pop(),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: AppDimensions.padding16),
                                side: const BorderSide(color: AppColors.outline),
                              ),
                              child: const Text('Cancel'),
                            ),
                          ),
                          const SizedBox(width: AppDimensions.spacing16),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _saveCustomer,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: AppColors.onPrimary,
                                padding: const EdgeInsets.symmetric(vertical: AppDimensions.padding16),
                              ),
                              child: _isLoading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.onPrimary),
                                      ),
                                    )
                                  : Text(
                                      widget.customer == null ? 'Add Customer' : 'Update Customer',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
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
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }

  Widget _buildStatusSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status',
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppDimensions.spacing8),
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    _status = CustomerStatus.active;
                  });
                },
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.padding12,
                    vertical: AppDimensions.padding12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _status == CustomerStatus.active
                          ? AppColors.primary
                          : AppColors.outline,
                      width: _status == CustomerStatus.active ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(AppDimensions.radius8),
                    color: _status == CustomerStatus.active
                        ? AppColors.primary.withOpacity(0.1)
                        : Colors.transparent,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _status == CustomerStatus.active
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        color: _status == CustomerStatus.active
                            ? AppColors.primary
                            : AppColors.grey,
                        size: 20,
                      ),
                      const SizedBox(width: AppDimensions.spacing8),
                      Flexible(
                        child: Text(
                          'Active',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: _status == CustomerStatus.active
                                ? AppColors.primary
                                : AppColors.onSurface,
                            fontWeight: _status == CustomerStatus.active
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.spacing12),
            Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    _status = CustomerStatus.inactive;
                  });
                },
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.padding12,
                    vertical: AppDimensions.padding12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _status == CustomerStatus.inactive
                          ? AppColors.primary
                          : AppColors.outline,
                      width: _status == CustomerStatus.inactive ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(AppDimensions.radius8),
                    color: _status == CustomerStatus.inactive
                        ? AppColors.primary.withOpacity(0.1)
                        : Colors.transparent,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _status == CustomerStatus.inactive
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        color: _status == CustomerStatus.inactive
                            ? AppColors.primary
                            : AppColors.grey,
                        size: 20,
                      ),
                      const SizedBox(width: AppDimensions.spacing8),
                      Flexible(
                        child: Text(
                          'Inactive',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: _status == CustomerStatus.inactive
                                ? AppColors.primary
                                : AppColors.onSurface,
                            fontWeight: _status == CustomerStatus.inactive
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _saveCustomer() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() {
      _isLoading = true;
    });
    
    try {
      if (widget.customer == null) {
        // Adding new customer
        await ref.read(customerNotifierProvider.notifier).addCustomer(
          name: _nameController.text.trim(),
          mobile: _mobileController.text.trim(),
          email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
          status: _status,
        );
      } else {
        // Updating existing customer
        final updatedCustomer = widget.customer!.copyWith(
          name: _nameController.text.trim(),
          mobile: _mobileController.text.trim(),
          email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
          status: _status,
          updatedAt: DateTime.now(),
        );
        await ref.read(customerNotifierProvider.notifier).updateCustomer(updatedCustomer);
      }
      
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.customer == null
                ? 'Customer "${_nameController.text.trim()}" added successfully'
                : 'Customer "${_nameController.text.trim()}" updated successfully'
            ),
            backgroundColor: AppColors.success,
          ),
        );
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