import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'contact_service.g.dart';

/// Service for managing mobile contacts integration
@riverpod
class ContactService extends _$ContactService {
  @override
  Future<void> build() async {
    // Initialize contact service
  }

  /// Check if contact permission is granted
  Future<bool> hasContactPermission() async {
    final status = await Permission.contacts.status;
    return status.isGranted;
  }

  /// Request contact permission
  Future<bool> requestContactPermission() async {
    final status = await Permission.contacts.request();
    return status.isGranted;
  }

  /// Get all contacts from mobile device
  Future<List<Contact>> getContacts() async {
    try {
      if (!await hasContactPermission()) {
        final granted = await requestContactPermission();
        if (!granted) {
          throw Exception('Contact permission denied');
        }
      }

      final contacts = await FlutterContacts.getContacts(
        withProperties: true,
        withPhoto: false, // We don't need photos for billing
        withThumbnail: false,
      );

      // Sort contacts by name
      contacts.sort((a, b) {
        final nameA = a.displayName.toLowerCase();
        final nameB = b.displayName.toLowerCase();
        return nameA.compareTo(nameB);
      });

      return contacts;
    } catch (e) {
      throw Exception('Failed to fetch contacts: $e');
    }
  }

  /// Search contacts by name or phone number
  Future<List<Contact>> searchContacts(String query) async {
    final allContacts = await getContacts();
    final lowerQuery = query.toLowerCase();
    
    return allContacts.where((contact) {
      final name = contact.displayName.toLowerCase();
      final phones = contact.phones.map((p) => p.number.toLowerCase()).join(' ');
      return name.contains(lowerQuery) || phones.contains(lowerQuery);
    }).toList();
  }

  /// Get contact by phone number
  Future<Contact?> getContactByPhone(String phoneNumber) async {
    final contacts = await getContacts();
    final cleanPhone = _cleanPhoneNumber(phoneNumber);
    
    for (final contact in contacts) {
      for (final phone in contact.phones) {
        if (_cleanPhoneNumber(phone.number) == cleanPhone) {
          return contact;
        }
      }
    }
    return null;
  }

  /// Clean phone number for comparison (remove spaces, dashes, etc.)
  String _cleanPhoneNumber(String phone) {
    return phone.replaceAll(RegExp(r'[^\d+]'), '');
  }

  /// Get primary phone number from contact
  String? getPrimaryPhone(Contact contact) {
    if (contact.phones.isEmpty) return null;
    
    // Try to find mobile number first
    for (final phone in contact.phones) {
      if (phone.label == PhoneLabel.mobile) {
        return phone.number;
      }
    }
    
    // Return first phone number if no mobile found
    return contact.phones.first.number;
  }

  /// Get all phone numbers from contact
  List<String> getAllPhones(Contact contact) {
    return contact.phones.map((phone) => phone.number).toList();
  }

  /// Check if contact has email
  bool hasEmail(Contact contact) {
    return contact.emails.isNotEmpty;
  }

  /// Get primary email from contact
  String? getPrimaryEmail(Contact contact) {
    if (contact.emails.isEmpty) return null;
    return contact.emails.first.address;
  }

  /// Get contact display info for UI
  Map<String, dynamic> getContactDisplayInfo(Contact contact) {
    return {
      'id': contact.id,
      'name': contact.displayName,
      'phone': getPrimaryPhone(contact),
      'email': getPrimaryEmail(contact),
      'allPhones': getAllPhones(contact),
      'hasEmail': hasEmail(contact),
      'hasPhone': contact.phones.isNotEmpty,
    };
  }
}
