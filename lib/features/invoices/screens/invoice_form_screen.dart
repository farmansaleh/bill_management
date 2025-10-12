import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/models/invoice.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/models/product.dart';
import '../../../shared/models/invoice_item.dart';
import '../providers/invoice_provider.dart';
import '../../customers/providers/customer_provider.dart';
import '../../products/providers/product_provider.dart';
import '../../../shared/services/invoice_service.dart';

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
  PaymentStatus _paymentStatus = PaymentStatus.pending;
  DateTime _issueDate = DateTime.now();
  
  List<InvoiceItem> _items = [];

  @override
  void initState() {
    super.initState();
    if (widget.invoice != null) {
      _invoiceNumberController.text = widget.invoice!.invoiceNumber;
      _notesController.text = widget.invoice!.notes ?? '';
      _selectedCustomer = widget.invoice!.customer;
      _paymentStatus = widget.invoice!.paymentStatus;
      _issueDate = widget.invoice!.issueDate;
      _items = List.from(widget.invoice!.items);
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
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.padding16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Invoice Information'),
              const SizedBox(height: AppDimensions.spacing16),
              
              _buildTextField(
                controller: _invoiceNumberController,
                label: 'Invoice Number *',
                hint: 'Enter invoice number',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Invoice number is required';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: AppDimensions.spacing16),
              
              _buildCustomerSelector(),
              
              const SizedBox(height: AppDimensions.spacing16),
              
              _buildTextField(
                controller: _addressController,
                label: 'Delivery Address',
                hint: 'Enter delivery address for this invoice',
                maxLines: 2,
              ),
              
              const SizedBox(height: AppDimensions.spacing24),
              
              _buildSectionTitle('Invoice Items'),
              const SizedBox(height: AppDimensions.spacing16),
              
              _buildItemsList(),
              
              const SizedBox(height: AppDimensions.spacing24),
              
              // Totals Summary
              if (_items.isNotEmpty) ...[
                _buildSectionTitle('Invoice Summary'),
                const SizedBox(height: AppDimensions.spacing16),
                _buildTotalsSummary(),
                const SizedBox(height: AppDimensions.spacing24),
              ],
              
              _buildSectionTitle('Notes'),
              const SizedBox(height: AppDimensions.spacing16),
              
              _buildTextField(
                controller: _notesController,
                label: 'Notes',
                hint: 'Enter any additional notes',
                maxLines: 3,
              ),
              
              const SizedBox(height: AppDimensions.spacing32),
              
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

  Widget _buildCustomerSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer *',
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppDimensions.spacing8),
        InkWell(
          onTap: _selectCustomer,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.padding16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(AppDimensions.radius8),
            ),
            child: Row(
              children: [
                Icon(Icons.person, color: AppColors.primary),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: Text(
                    _selectedCustomer?.name ?? 'Select a customer',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: _selectedCustomer == null ? Colors.grey : null,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildItemsList() {
    return Column(
      children: [
        // Header row
        Container(
          padding: const EdgeInsets.all(AppDimensions.padding12),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppDimensions.radius8),
          ),
          child: Row(
            children: [
              Expanded(flex: 2, child: Text('Product', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold))),
              Expanded(child: Text('Qty', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold))),
              Expanded(child: Text('Rate', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold))),
              Expanded(child: Text('Total', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold))),
              const SizedBox(width: 40), // Space for delete button
            ],
          ),
        ),
        
        const SizedBox(height: AppDimensions.spacing8),
        
        // Items rows
        ..._items.asMap().entries.map((entry) {
          int index = entry.key;
          InvoiceItem item = entry.value;
          return _buildItemRow(index, item);
        }).toList(),
        
        // Add new item row
        _buildAddItemRow(),
      ],
    );
  }

  Widget _buildItemRow(int index, InvoiceItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacing8),
      padding: const EdgeInsets.all(AppDimensions.padding12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
      ),
      child: Column(
        children: [
          // Main row
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.product.name,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (item.width > 0 && item.height > 0)
                      Text(
                        '${item.width}" × ${item.height}"',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Text(
                  'Qty: ${item.quantity.toStringAsFixed(0)}',
                  style: AppTextStyles.bodyMedium,
                ),
              ),
              Expanded(
                child: Text(
                  'Rate: ₹${item.unitPrice.toStringAsFixed(2)}',
                  style: AppTextStyles.bodyMedium,
                ),
              ),
              Expanded(
                child: Text(
                  '₹${item.totalAmount.toStringAsFixed(2)}',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => _deleteItem(index),
                icon: const Icon(Icons.delete, color: AppColors.error, size: 20),
              ),
            ],
          ),
          
          // Details row
          if (item.area > 0)
            Padding(
              padding: const EdgeInsets.only(top: AppDimensions.spacing4),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      'Area: ${item.area.toStringAsFixed(2)} sq ft',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacing4),
                  Flexible(
                    flex: 3,
                    child: Text(
                      'Calc: ${item.area.toStringAsFixed(2)} × ${item.quantity.toStringAsFixed(0)} × ₹${item.unitPrice.toStringAsFixed(2)}',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAddItemRow() {
    return _AddItemRow(
      onAddItem: _addItemFromRow,
    );
  }

  Widget _buildTotalsSummary() {
    double subtotal = 0.0;
    for (final item in _items) {
      subtotal += item.totalAmount;
    }
    
    final taxRate = 0.0;
    final taxAmount = subtotal * taxRate;
    final discountAmount = 0.0;
    final totalAmount = subtotal + taxAmount - discountAmount;
    
    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          _buildTotalRow('Subtotal', subtotal),
          _buildTotalRow('Tax (0%)', taxAmount),
          _buildTotalRow('Discount', -discountAmount),
          const Divider(),
          _buildTotalRow('Total', totalAmount, isTotal: true),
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
                ? AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold)
                : AppTextStyles.bodyMedium,
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: isTotal 
                ? AppTextStyles.titleLarge.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  )
                : AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600),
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
    double subtotal = 0.0;
    for (final item in _items) {
      subtotal += item.totalAmount;
    }
    
    final taxRate = 0.0;
    final taxAmount = subtotal * taxRate;
    final discountAmount = 0.0;
    final totalAmount = subtotal + taxAmount - discountAmount;
    
    setState(() {
      // Update totals if needed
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
        // Calculate totals
        double subtotal = 0.0;
        for (final item in _items) {
          subtotal += item.totalAmount;
        }
        
        final taxRate = 0.0;
        final taxAmount = subtotal * taxRate;
        final discountAmount = 0.0;
        final totalAmount = subtotal + taxAmount - discountAmount;
        
        if (widget.invoice == null) {
          // Create new invoice
          await ref.read(invoiceNotifierProvider.notifier).addInvoice(
            invoiceNumber: _invoiceNumberController.text.trim(),
            customer: _selectedCustomer!,
            items: _items,
            issueDate: _issueDate,
            paymentStatus: _paymentStatus,
            subtotal: subtotal,
            taxRate: taxRate,
            taxAmount: taxAmount,
            discountAmount: discountAmount,
            totalAmount: totalAmount,
            notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
          );
        } else {
          // Update existing invoice
          final updatedInvoice = widget.invoice!.copyWith(
            invoiceNumber: _invoiceNumberController.text.trim(),
            customer: _selectedCustomer!,
            items: _items,
            issueDate: _issueDate,
            paymentStatus: _paymentStatus,
            subtotal: subtotal,
            taxRate: taxRate,
            taxAmount: taxAmount,
            discountAmount: discountAmount,
            totalAmount: totalAmount,
            notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
            updatedAt: DateTime.now(),
          );
          await ref.read(invoiceNotifierProvider.notifier).updateInvoice(updatedInvoice);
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
    final customersAsync = ref.watch(customerListProvider);
    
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
              padding: const EdgeInsets.all(AppDimensions.padding24),
              child: Row(
                children: [
                  Icon(
                    Icons.person,
                    color: AppColors.primary,
                    size: 28,
                  ),
                  const SizedBox(width: AppDimensions.spacing12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Customer',
                          style: AppTextStyles.titleLarge.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Choose a customer for this invoice',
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
            ),
            
            // Customer List
            Expanded(
              child: customersAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 64, color: AppColors.error),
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
                          Icon(Icons.person_off, size: 64, color: AppColors.grey),
                          const SizedBox(height: AppDimensions.spacing16),
                          Text(
                            'No customers found',
                            style: AppTextStyles.titleMedium.copyWith(
                              color: AppColors.grey,
                            ),
                          ),
                          const SizedBox(height: AppDimensions.spacing8),
                          Text(
                            'Create a customer first',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppDimensions.padding16),
                    itemCount: customers.length,
                    itemBuilder: (context, index) {
                      final customer = customers[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: AppDimensions.spacing8),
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
    final productsAsync = ref.watch(productListProvider);
    
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacing8),
      padding: const EdgeInsets.all(AppDimensions.padding12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary.withOpacity(0.3), style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
      ),
      child: Column(
        children: [
          // Product Selection
          LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                children: [
                  // Product Dropdown (full width on small screens)
                  DropdownButtonFormField<Product?>(
                    value: _selectedProduct,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Product',
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    ),
                    items: productsAsync.when(
                      data: (products) => [
                        const DropdownMenuItem<Product?>(
                          value: null,
                          child: Text('Select Product'),
                        ),
                        ...products.map((product) => DropdownMenuItem<Product?>(
                          value: product,
                          child: Text(product.name, overflow: TextOverflow.ellipsis),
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
                  const SizedBox(height: AppDimensions.spacing8),
                  // Width and Height in a row
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _widthController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Width (in)',
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.spacing8),
                      Expanded(
                        child: TextField(
                          controller: _heightController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Height (in)',
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
          
          const SizedBox(height: AppDimensions.spacing8),
          
          // Quantity, Rate, and Amount
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _qtyController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Qty',
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.spacing4),
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _rateController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Rate',
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.spacing4),
              Expanded(
                flex: 3,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _calculateAmount(),
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: _addItem,
                icon: const Icon(Icons.add_circle, color: AppColors.primary, size: 28),
              ),
            ],
          ),
        ],
      ),
    );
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