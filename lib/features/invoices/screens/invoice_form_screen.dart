import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_icons.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/models/product.dart';
import '../../../shared/models/invoice_item.dart';
import '../../../shared/models/specification.dart';
import '../../../shared/widgets/consistent_card.dart';
import '../../../shared/widgets/progressive_disclosure.dart';
import '../providers/invoice_provider.dart';
import '../../customers/providers/customer_provider.dart';
import '../../products/providers/product_provider.dart';
import '../../../shared/services/invoice_service.dart';
import '../widgets/specification_input_widget.dart';

class InvoiceFormScreen extends ConsumerStatefulWidget {
  final Invoice? invoice;

  const InvoiceFormScreen({super.key, this.invoice});

  @override
  ConsumerState<InvoiceFormScreen> createState() => _InvoiceFormScreenState();
}

class _InvoiceFormScreenState extends ConsumerState<InvoiceFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _invoiceNumberController = TextEditingController();
  final _notesController = TextEditingController();
  final _addressController = TextEditingController();

  Customer? _selectedCustomer;
  DateTime _issueDate = DateTime.now();
  double _taxRate = 0.0;
  double _discountAmount = 0.0;
  
  List<InvoiceItem> _items = [];
  List<Specification> _specifications = [];

  @override
  void initState() {
    super.initState();
    if (widget.invoice != null) {
      _invoiceNumberController.text = widget.invoice!.invoiceNumber;
      _notesController.text = widget.invoice!.notes ?? '';
      _addressController.text = widget.invoice!.deliveryAddress ?? '';
      _selectedCustomer = widget.invoice!.customer;
      _issueDate = widget.invoice!.issueDate;
      _taxRate = widget.invoice!.taxRate;
      _discountAmount = widget.invoice!.discountAmount;
      _items = List.from(widget.invoice!.items);
      _specifications = List.from(widget.invoice!.specifications);
    } else {
      // Generate invoice number for new invoices
      _invoiceNumberController.text = InvoiceService.generateInvoiceNumber();
      // Set current date for new invoices
      _issueDate = DateTime.now();
    }
  }

  @override
  void dispose() {
    _invoiceNumberController.dispose();
    _notesController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.invoice == null ? 'Create Invoice' : 'Edit Invoice'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        actions: [
          TextButton(
            onPressed: _saveInvoice,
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
                    _buildSectionTitle('Invoice Information'),
                    const SizedBox(height: AppDimensions.spacing12),
                    
                    // Only show invoice number when editing existing invoice
                    if (widget.invoice != null) ...[
                      _buildTextField(
                        controller: _invoiceNumberController,
                        label: 'Invoice Number',
                        hint: 'Auto-generated',
                        enabled: false, // Read-only for existing invoices
                        icon: AppIcons.invoices,
                      ),
                      const SizedBox(height: AppDimensions.spacing12),
                    ],
                    
                    _buildCustomerSelector(),

                    const SizedBox(height: AppDimensions.spacing12),

                    _buildTextField(
                      controller: _addressController,
                      label: 'Delivery Address',
                      hint: 'Enter delivery address for this invoice',
                      maxLines: 2,
                      icon: AppIcons.address,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimensions.spacing12),

              ConsistentCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Invoice Items'),
                    const SizedBox(height: AppDimensions.spacing12),
                    _buildItemsList(),
                  ],
                ),
              ),

              // Totals Summary
              if (_items.isNotEmpty) ...[
                const SizedBox(height: AppDimensions.spacing12),
                ConsistentCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('Invoice Summary'),
                      const SizedBox(height: AppDimensions.spacing12),
                      _buildTotalsSummary(),
                    ],
                  ),
                ),
              ],
              
              const SizedBox(height: AppDimensions.spacing12),
              
              ConsistentCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Notes & Specifications'),
                    const SizedBox(height: AppDimensions.spacing12),

                    _buildTextField(
                      controller: _notesController,
                      label: 'Notes',
                      hint: 'Enter any additional notes',
                      maxLines: 3,
                      icon: AppIcons.notes,
                    ),
                    
                    const SizedBox(height: AppDimensions.spacing12),
                    
                    Row(
                      children: [
                        Icon(
                          AppIcons.specification,
                          size: AppDimensions.iconSize20,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: AppDimensions.spacing8),
                        Text(
                          'Specifications',
                          style: AppTextStyles.bodyLarge.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.spacing8),
                    
                    SpecificationInputWidget(
                      specifications: _specifications,
                      onSpecificationsChanged: (specs) {
                        setState(() {
                          _specifications = specs;
                        });
                      },
                    ),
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
    bool enabled = true,
    IconData? icon,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      enabled: enabled,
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

  Widget _buildCustomerSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              AppIcons.customer,
              size: AppDimensions.iconSize20,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppDimensions.spacing8),
            Text(
              'Customer *',
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacing8),
        InkWell(
          onTap: _selectCustomer,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.padding12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.outline),
              borderRadius: BorderRadius.circular(AppDimensions.radius8),
              color: AppColors.surface,
            ),
            child: Row(
              children: [
                Icon(
                  AppIcons.customer,
                  color: AppColors.primary,
                  size: AppDimensions.iconSize20,
                ),
                const SizedBox(width: AppDimensions.spacing10),
                Expanded(
                  child: Text(
                    _selectedCustomer?.name ?? 'Select a customer',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: _selectedCustomer == null ? AppColors.onSurfaceVariant : AppColors.onSurface,
                    ),
                  ),
                ),
                Icon(
                  AppIcons.right,
                  color: AppColors.primary,
                  size: AppDimensions.iconSize16,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTaxDiscountSection() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Tax Rate (%)',
                    hintText: '0.0',
                    prefixIcon: const Icon(Icons.percent),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radius8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.padding12,
                      vertical: AppDimensions.padding12,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _taxRate = double.tryParse(value) ?? 0.0;
                      _calculateTotals();
                    });
                  },
                  controller: TextEditingController(text: _taxRate.toString())
                    ..selection = TextSelection.fromPosition(
                      TextPosition(offset: _taxRate.toString().length),
                    ),
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Discount (₹)',
                    hintText: '0.00',
                    prefixIcon: const Icon(Icons.discount),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radius8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.padding12,
                      vertical: AppDimensions.padding12,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _discountAmount = double.tryParse(value) ?? 0.0;
                      _calculateTotals();
                    });
                  },
                  controller: TextEditingController(text: _discountAmount.toStringAsFixed(2))
                    ..selection = TextSelection.fromPosition(
                      TextPosition(offset: _discountAmount.toStringAsFixed(2).length),
                    ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemsList() {
    return Column(
      children: [
        // Items table with horizontal scroll
        if (_items.isNotEmpty)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
              ),
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(
                  AppColors.primary.withOpacity(0.1),
                ),
                columnSpacing: 20,
                dataRowMinHeight: 48,
                dataRowMaxHeight: 60,
                columns: [
                  DataColumn(
                    label: Text('Product', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('Width', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('Height', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('Sq.Ft', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('Qty', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('Rate', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('Total', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('Action', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                  ),
                ],
                rows: _items.asMap().entries.map((entry) {
                  int index = entry.key;
                  InvoiceItem item = entry.value;
                  return DataRow(
                    cells: [
                      DataCell(
                        Tooltip(
                          message: item.product.name,
                          child: SizedBox(
                            width: 150,
                            child: Text(
                              item.product.name,
                              style: AppTextStyles.bodyMedium,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        Text(
                          item.width > 0 ? '${item.width.toStringAsFixed(0)}"' : '-',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                      DataCell(
                        Text(
                          item.height > 0 ? '${item.height.toStringAsFixed(0)}"' : '-',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                      DataCell(
                        Text(
                          item.area > 0 ? item.area.toStringAsFixed(2) : '-',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                      DataCell(
                        Text(
                          item.quantity.toStringAsFixed(0),
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                      DataCell(
                        Text(
                          '₹${item.unitPrice.toStringAsFixed(2)}',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                      DataCell(
                        Text(
                          '₹${item.totalAmount.toStringAsFixed(2)}',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      DataCell(
                        IconButton(
                          onPressed: () => _deleteItem(index),
                          icon: const Icon(Icons.delete_outline, color: AppColors.error),
                          iconSize: 20,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        
        const SizedBox(height: AppDimensions.spacing12),
        
        // Add new item form (simple vertical layout)
        _buildAddItemRow(),
      ],
    );
  }

  Widget _buildAddItemRow() {
    return _AddItemRow(
      onAddItem: _addItemFromRow,
    );
  }

  Widget _buildTotalsSummary() {
    double totalAmount = 0.0;
    for (final item in _items) {
      totalAmount += item.totalAmount;
    }
    
    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding12),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            AppIcons.total,
            size: AppDimensions.iconSize20,
            color: AppColors.primary,
          ),
          const SizedBox(width: AppDimensions.spacing8),
          Expanded(
            child: _buildTotalRow('Total Amount', totalAmount, isTotal: true),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacing4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? AppTextStyles.titleMedium
                    .copyWith(fontWeight: FontWeight.bold)
                : AppTextStyles.bodyMedium,
          ),
          Text(
            '₹${amount.toStringAsFixed(2)}',
            style: isTotal 
                ? AppTextStyles.titleLarge.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  )
                : AppTextStyles.titleMedium
                    .copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _saveInvoice,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radius8),
          ),
        ),
        child: Text(
          widget.invoice == null ? 'Create Invoice' : 'Update Invoice',
          style: AppTextStyles.titleMedium.copyWith(
            color: AppColors.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void _selectCustomer() {
    showDialog(
      context: context,
      builder: (context) => _CustomerSelectionDialog(
        onCustomerSelected: (customer) {
          setState(() {
            _selectedCustomer = customer;
          });
        },
      ),
    );
  }

  void _addItemFromRow(Map<String, dynamic> itemData) {
    final product = itemData['product'] as Product;
    final width = itemData['width'] as double;
    final height = itemData['height'] as double;
    final sqft = itemData['sqft'] as double;
    final qty = itemData['qty'] as double;
    final rate = itemData['rate'] as double;
    final amt = itemData['amt'] as double;

    final item = InvoiceItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      product: product,
      quantity: qty,
      unitPrice: rate,
      width: width,
      height: height,
      area: sqft,
      totalAmount: amt,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    setState(() {
      _items.add(item);
    });

    _calculateTotals();
  }

  void _deleteItem(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Item'),
        content: const Text('Are you sure you want to delete this item?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _items.removeAt(index);
              });
              _calculateTotals();
              Navigator.of(context).pop();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _calculateTotals() {
    // Force rebuild to update totals display
    setState(() {
      // Totals are calculated in _buildTotalsSummary
    });
  }

  void _saveInvoice() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedCustomer == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a customer'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      if (_items.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please add at least one item'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      try {
        // Calculate total
        double totalAmount = 0.0;
        for (final item in _items) {
          totalAmount += item.totalAmount;
        }
        
        if (widget.invoice == null) {
          // Create new invoice
          await ref.read(invoiceNotifierProvider.notifier).addInvoice(
            invoiceNumber: _invoiceNumberController.text.trim(),
            customer: _selectedCustomer!,
            items: _items,
            issueDate: _issueDate,
            subtotal: totalAmount,
            taxRate: 0.0,
            taxAmount: 0.0,
            discountAmount: 0.0,
            totalAmount: totalAmount,
            notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
            specifications: _specifications,
            deliveryAddress: _addressController.text.trim().isEmpty ? null : _addressController.text.trim(),
          );
        } else {
          // Update existing invoice
          final updatedInvoice = widget.invoice!.copyWith(
            invoiceNumber: _invoiceNumberController.text.trim(),
            customer: _selectedCustomer!,
            items: _items,
            issueDate: _issueDate,
            subtotal: totalAmount,
            taxRate: 0.0,
            taxAmount: 0.0,
            discountAmount: 0.0,
            totalAmount: totalAmount,
            notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
            specifications: _specifications,
            deliveryAddress: _addressController.text.trim().isEmpty ? null : _addressController.text.trim(),
            updatedAt: DateTime.now(),
          );
          await ref
              .read(invoiceNotifierProvider.notifier)
              .updateInvoice(updatedInvoice);
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.invoice == null
                    ? 'Invoice created successfully!'
                    : 'Invoice updated successfully!',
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
      }
    }
  }
}

class _CustomerSelectionDialog extends ConsumerWidget {
  final Function(Customer) onCustomerSelected;

  const _CustomerSelectionDialog({required this.onCustomerSelected});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customersAsync = ref.watch(customerNotifierProvider);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(maxHeight: 500),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppDimensions.padding20),
              child: Row(
                children: [
                  Icon(
                    Icons.person,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: AppDimensions.spacing8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Customer',
                          style: AppTextStyles.titleLarge.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 17),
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
            ),

            // Customer List
            Expanded(
              child: customersAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline,
                          size: 64, color: AppColors.error),
                      const SizedBox(height: AppDimensions.spacing16),
                      Text('Error loading customers: $error'),
                    ],
                  ),
                ),
                data: (customers) {
                  if (customers.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person_off,
                              size: 64, color: AppColors.grey),
                          const SizedBox(height: AppDimensions.spacing16),
                          Text(
                            'No customers found',
                            style: AppTextStyles.titleMedium.copyWith(
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.padding16),
                    itemCount: customers.length,
                    itemBuilder: (context, index) {
                      final customer = customers[index];
                      return Card(
                        margin: const EdgeInsets.only(
                            bottom: AppDimensions.spacing8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColors.primary.withOpacity(0.1),
                            child: Icon(
                              Icons.person,
                              color: AppColors.primary,
                            ),
                          ),
                          title: Text(customer.name),
                          subtitle: Text(customer.mobile),
                          onTap: () {
                            onCustomerSelected(customer);
                            Navigator.of(context).pop();
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddItemRow extends ConsumerStatefulWidget {
  final Function(Map<String, dynamic>) onAddItem;

  const _AddItemRow({required this.onAddItem});

  @override
  ConsumerState<_AddItemRow> createState() => _AddItemRowState();
}

class _AddItemRowState extends ConsumerState<_AddItemRow> {
  Product? _selectedProduct;
  final _widthController = TextEditingController();
  final _heightController = TextEditingController();
  final _qtyController = TextEditingController();
  final _rateController = TextEditingController();

  @override
  void dispose() {
    _widthController.dispose();
    _heightController.dispose();
    _qtyController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(productNotifierProvider);

    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary.withOpacity(0.5)),
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
        color: AppColors.primary.withOpacity(0.05),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              const Icon(Icons.add_circle_outline, color: AppColors.primary, size: 24),
              const SizedBox(width: AppDimensions.spacing8),
              Text(
                'Add New Item',
                style: AppTextStyles.titleMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing16),
          
          // Product dropdown
          Container(
            constraints: const BoxConstraints(maxWidth: double.infinity),
            child: DropdownButtonFormField<Product?>(
              value: _selectedProduct,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: 'Product *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            selectedItemBuilder: (BuildContext context) {
              return productsAsync.when(
                data: (products) => [
                  const DropdownMenuItem<Product?>(
                    value: null,
                    child: Text('Select Product'),
                  ),
                  ...products.map((product) => DropdownMenuItem<Product?>(
                    value: product,
                    child: Tooltip(
                      message: product.name,
                      child: Text(
                        product.name,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  )),
                ],
                loading: () => [const DropdownMenuItem<Product?>(
                  value: null,
                  child: Text('Loading...'),
                )],
                error: (_, __) => [const DropdownMenuItem<Product?>(
                  value: null,
                  child: Text('Error loading products'),
                )],
              );
            },
            items: productsAsync.when(
              data: (products) => [
                const DropdownMenuItem<Product?>(
                  value: null,
                  child: Text('Select Product'),
                ),
                ...products.map((product) => DropdownMenuItem<Product?>(
                  value: product,
                  child: Tooltip(
                    message: product.name,
                    child: Text(
                      product.name,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                )),
              ],
              loading: () => [const DropdownMenuItem<Product?>(
                value: null,
                child: Text('Loading...'),
              )],
              error: (_, __) => [const DropdownMenuItem<Product?>(
                value: null,
                child: Text('Error loading products'),
              )],
            ),
            onChanged: (Product? product) {
              setState(() {
                _selectedProduct = product;
              });
            },
            ),
          ),
          const SizedBox(height: AppDimensions.spacing12),
          
          // Width and Height
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _widthController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Width (inches)',
                    hintText: '0',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radius8),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: TextFormField(
                  controller: _heightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Height (inches)',
                    hintText: '0',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radius8),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          
          // Sq.Ft (calculated) - Read only
          TextFormField(
            enabled: false,
            decoration: InputDecoration(
              labelText: 'Square Feet (calculated)',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
              ),
              filled: true,
              fillColor: Colors.grey[100],
            ),
            controller: TextEditingController(text: _calculateSqFt()),
          ),
          const SizedBox(height: AppDimensions.spacing12),
          
          // Quantity and Rate
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _qtyController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Quantity *',
                    hintText: '0',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radius8),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: TextFormField(
                  controller: _rateController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Rate *',
                    hintText: '0.00',
                    prefixText: '₹',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radius8),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          
          // Total (calculated) - Read only
          TextFormField(
            enabled: false,
            decoration: InputDecoration(
              labelText: 'Total Amount',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
              ),
              filled: true,
              fillColor: AppColors.primary.withOpacity(0.1),
            ),
            controller: TextEditingController(text: _calculateAmount()),
            style: AppTextStyles.titleMedium.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing16),
          
          // Add button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: _addItem,
              icon: const Icon(Icons.add, size: 24),
              label: const Text('Add Item', style: TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  String _calculateSqFt() {
    final width = double.tryParse(_widthController.text) ?? 0.0;
    final height = double.tryParse(_heightController.text) ?? 0.0;
    final sqft = (width * height) / 144;
    return sqft > 0 ? sqft.toStringAsFixed(2) : '0.00';
  }

  String _calculateAmount() {
    if (_selectedProduct == null) return '0.00';

    final width = double.tryParse(_widthController.text) ?? 0.0;
    final height = double.tryParse(_heightController.text) ?? 0.0;
    final qty = double.tryParse(_qtyController.text) ?? 0.0;
    final rate = double.tryParse(_rateController.text) ?? 0.0;

    final sqft = (width * height) / 144; // Convert to square feet
    final amt = sqft * qty * rate;

    return '₹${amt.toStringAsFixed(2)}';
  }

  void _addItem() {
    if (_selectedProduct == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a product'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final width = double.tryParse(_widthController.text) ?? 0.0;
    final height = double.tryParse(_heightController.text) ?? 0.0;
    final qty = double.tryParse(_qtyController.text) ?? 0.0;
    final rate = double.tryParse(_rateController.text) ?? 0.0;

    if (qty <= 0 || rate <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid quantity and rate'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final sqft = (width * height) / 144; // Convert to square feet
    final amt = sqft * qty * rate;

    widget.onAddItem({
      'product': _selectedProduct!,
      'width': width,
      'height': height,
      'sqft': sqft,
      'qty': qty,
      'rate': rate,
      'amt': amt,
    });

    // Clear fields
    _selectedProduct = null;
    _widthController.clear();
    _heightController.clear();
    _qtyController.clear();
    _rateController.clear();
    setState(() {});
  }
}

