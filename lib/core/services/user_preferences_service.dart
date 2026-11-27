import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SavedAddress {
  final String label;
  final String line1;
  final String line2;

  const SavedAddress({
    required this.label,
    required this.line1,
    required this.line2,
  });

  factory SavedAddress.fromJson(Map<String, dynamic> json) => SavedAddress(
        label: json['label'] as String? ?? 'Home',
        line1: json['line1'] as String? ?? '',
        line2: json['line2'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'line1': line1,
        'line2': line2,
      };
}

/// Persists user settings preferences (addresses, notifications, connected accounts)
/// locally via SharedPreferences alongside the backend `/auth/profile` & `/shoes` APIs.
class UserPreferencesService {
  static const _addressesKey = 'ed_saved_addresses';
  static const _notificationsKey = 'ed_notification_prefs';
  static const _connectedKey = 'ed_connected_accounts';
  static const _donorShareKey = 'ed_share_donor_info';

  static const List<SavedAddress> defaultAddresses = [
    SavedAddress(
      label: 'Home',
      line1: '42 Prospect Street',
      line2: 'Cambridge, MA 02139',
    ),
    SavedAddress(
      label: 'Work',
      line1: '82 Mercer St, Floor 3',
      line2: 'New York, NY 10012',
    ),
  ];

  static Future<List<SavedAddress>> getAddresses() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_addressesKey);
      if (raw == null || raw.isEmpty) return List.of(defaultAddresses);
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => SavedAddress.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return List.of(defaultAddresses);
    }
  }

  static Future<void> saveAddresses(List<SavedAddress> addresses) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _addressesKey,
        jsonEncode(addresses.map((e) => e.toJson()).toList()),
      );
    } catch (_) {}
  }

  static Future<Map<String, bool>> getNotificationPrefs() async {
    final defaults = {
      'pickups': true,
      'marketplace': true,
      'scanUpdates': true,
      'badges': true,
      'emailReceipts': true,
      'emailCommunity': false,
    };
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_notificationsKey);
      if (raw == null || raw.isEmpty) return defaults;
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return defaults.map((k, v) => MapEntry(k, decoded[k] as bool? ?? v));
    } catch (_) {
      return defaults;
    }
  }

  static Future<void> saveNotificationPrefs(Map<String, bool> map) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_notificationsKey, jsonEncode(map));
    } catch (_) {}
  }

  static Future<Map<String, bool>> getConnectedAccounts() async {
    final defaults = {'Ebay': true, 'Poshmark': false, 'Depop': false};
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_connectedKey);
      if (raw == null || raw.isEmpty) return defaults;
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return defaults.map((k, v) => MapEntry(k, decoded[k] as bool? ?? v));
    } catch (_) {
      return defaults;
    }
  }

  static Future<void> saveConnectedAccounts(Map<String, bool> map) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_connectedKey, jsonEncode(map));
    } catch (_) {}
  }

  static Future<bool> getShareDonorInfo() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_donorShareKey) ?? true;
    } catch (_) {
      return true;
    }
  }

  static Future<void> saveShareDonorInfo(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_donorShareKey, value);
    } catch (_) {}
  }
}
