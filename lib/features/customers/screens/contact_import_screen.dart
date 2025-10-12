import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/models/customer.dart';
import '../../../shared/services/contact_service.dart';
import '../../../shared/services/customer_service.dart';
import '../providers/customer_provider.dart';
import '../widgets/add_customer_modal.dart';

/// Screen for importing customers from mobile contacts
class ContactImportScreen extends ConsumerStatefulWidget {
  const ContactImportScreen({super.key});

  @override
  ConsumerState<ContactImportScreen> createState() =>
      _ContactImportScreenState();
}

class _ContactImportScreenState extends ConsumerState<ContactImportScreen> {
  final _searchController = TextEditingController();
  List<Contact> _contacts = [];
  List<Contact> _filteredContacts = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _canOpenSettings = false;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadContacts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _canOpenSettings = false;
    });

    try {
      final contactService = ref.read(contactServiceProvider.notifier);
      final contacts = await contactService.getContacts();

      setState(() {
        _contacts = contacts;
        _filteredContacts = contacts;
        _isLoading = false;
      });
    } on ContactPermissionException catch (e) {
      setState(() {
        _errorMessage = e.message;
        _canOpenSettings = e.canOpenSettings;
        _isLoading = false;
      });
    } on ContactLoadException catch (e) {
      setState(() {
        _errorMessage = e.message;
        _canOpenSettings = false;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'An unexpected error occurred: ${e.toString()}';
        _canOpenSettings = false;
        _isLoading = false;
      });
    }
  }

  Future<void> _openSettings() async {
    await openAppSettings();
    // Give user time to grant permission and return
    await Future.delayed(const Duration(seconds: 1));
    // Retry loading contacts
    _loadContacts();
  }

  void _filterContacts(String query) {
    // Cancel previous timer if it exists
    _debounceTimer?.cancel();

    // Create new timer for debouncing (300ms delay)
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      setState(() {
        if (query.isEmpty) {
          _filteredContacts = _contacts;
        } else {
          _filteredContacts = _contacts.where((contact) {
            final name = contact.displayName.toLowerCase();
            final phones =
                contact.phones.map((p) => p.number.toLowerCase()).join(' ');
            final searchQuery = query.toLowerCase();
            return name.contains(searchQuery) || phones.contains(searchQuery);
          }).toList();
        }
      });
    });
  }

  Future<void> _importContact(Contact contact) async {
    try {
      final contactService = ref.read(contactServiceProvider.notifier);
      final displayInfo = contactService.getContactDisplayInfo(contact);

      final name = displayInfo['name'] as String;
      final mobile = displayInfo['phone'] as String? ?? '';
      final email = displayInfo['email'] as String?;

      // Check if customer already exists with this mobile number
      if (CustomerService.isDuplicateMobile(mobile)) {
        final existingCustomer = CustomerService.getCustomerByMobile(mobile);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'Customer "${existingCustomer?.name}" already exists with this mobile number'),
              backgroundColor: AppColors.warning,
              duration: const Duration(seconds: 3),
            ),
          );
        }
        return;
      }

      await ref.read(customerNotifierProvider.notifier).addCustomer(
            name: name,
            mobile: mobile,
            email: email,
            status: CustomerStatus.active,
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Customer "$name" imported successfully'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to import contact: $e'),
            backgroundColor: AppColors.error,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _showAddCustomerModal() async {
    final result = await showDialog<Customer>(
      context: context,
      builder: (context) => const AddCustomerModal(),
    );

    if (result != null && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Import Customer from Contacts'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: _showAddCustomerModal,
            tooltip: 'Add New Customer',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppDimensions.padding16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search contacts...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _filterContacts('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                ),
              ),
              onChanged: _filterContacts,
            ),
          ),

          // Content
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: AppDimensions.spacing16),
            Text('Loading contacts...'),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.padding24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _canOpenSettings ? Icons.settings : Icons.error_outline,
                size: 64,
                color: _canOpenSettings ? AppColors.warning : AppColors.error,
              ),
              const SizedBox(height: AppDimensions.spacing16),
              Text(
                _canOpenSettings
                    ? 'Permission Required'
                    : 'Failed to load contacts',
                style: AppTextStyles.headlineSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.spacing12),
              Text(
                _errorMessage!,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.spacing24),
              if (_canOpenSettings) ...[
                ElevatedButton.icon(
                  onPressed: _openSettings,
                  icon: const Icon(Icons.settings),
                  label: const Text('Open Settings'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.onPrimary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.padding24,
                      vertical: AppDimensions.padding12,
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.spacing12),
              ],
              OutlinedButton.icon(
                onPressed: _loadContacts,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.padding24,
                    vertical: AppDimensions.padding12,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_filteredContacts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.contacts_outlined,
              size: 64,
              color: AppColors.grey,
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Text(
              _searchController.text.isEmpty
                  ? 'No contacts found'
                  : 'No matching contacts',
              style: AppTextStyles.headlineSmall.copyWith(
                color: AppColors.grey,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing8),
            Text(
              _searchController.text.isEmpty
                  ? 'Your device doesn\'t have any contacts'
                  : 'Try a different search term',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            if (_searchController.text.isEmpty) ...[
              const SizedBox(height: AppDimensions.spacing24),
              ElevatedButton.icon(
                onPressed: _showAddCustomerModal,
                icon: const Icon(Icons.person_add),
                label: const Text('Add New Customer'),
              ),
            ],
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.padding16),
      itemCount: _filteredContacts.length,
      itemBuilder: (context, index) {
        final contact = _filteredContacts[index];
        return _buildContactCard(contact);
      },
    );
  }

  Widget _buildContactCard(Contact contact) {
    final contactService = ref.read(contactServiceProvider.notifier);
    final displayInfo = contactService.getContactDisplayInfo(contact);

    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.margin12),
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: InkWell(
        onTap: () => _importContact(contact),
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.padding16),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                backgroundColor: AppColors.primary,
                radius: 24,
                child: Text(
                  displayInfo['name'].isNotEmpty ? displayInfo['name'][0].toUpperCase() : '?',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: AppDimensions.spacing12),

              // Contact Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayInfo['name'],
                      style: AppTextStyles.titleMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (displayInfo['phone'] != null) ...[
                      const SizedBox(height: AppDimensions.spacing4),
                      Row(
                        children: [
                          Icon(
                            Icons.phone,
                            size: 16,
                            color: AppColors.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppDimensions.spacing4),
                          Text(
                            displayInfo['phone'],
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (displayInfo['email'] != null) ...[
                      const SizedBox(height: AppDimensions.spacing4),
                      Row(
                        children: [
                          Icon(
                            Icons.email,
                            size: 16,
                            color: AppColors.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppDimensions.spacing4),
                          Expanded(
                            child: Text(
                              displayInfo['email'],
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.onSurfaceVariant,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              // Import Button
              IconButton(
                onPressed: () => _importContact(contact),
                icon: const Icon(Icons.add_circle_outline),
                tooltip: 'Import Contact',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
