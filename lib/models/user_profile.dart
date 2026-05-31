import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'product.dart';

class UserProfile {
  final String email;
  String name;
  String phone;
  String gender;
  String dob;
  String address;
  String? profileImagePath;
  final List<Product> cart;
  final List<Product> favorites;
  final List<Map<String, dynamic>> orders;
  final List<String> coupons;

  UserProfile({
    required this.email,
    required this.name,
    this.phone = '+94 77 123 4567',
    this.gender = 'Male',
    this.dob = '15 May 1995',
    this.address = 'No. 45, Urban Edge Towers, Colombo 07, Sri Lanka',
    this.profileImagePath,
    List<Product>? cart,
    List<Product>? favorites,
    List<Map<String, dynamic>>? orders,
    List<String>? coupons,
  })  : cart = cart ?? [],
        favorites = favorites ?? [],
        orders = orders ?? [], // Default to empty orders for newly registered accounts
        coupons = coupons ?? ['WELCOME10', 'SPRING20', 'FREESHIP'];

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'name': name,
      'phone': phone,
      'gender': gender,
      'dob': dob,
      'address': address,
      'profileImagePath': profileImagePath,
      'cart': cart.map((p) => p.toJson()).toList(),
      'favorites': favorites.map((p) => p.toJson()).toList(),
      'orders': orders,
      'coupons': coupons,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final cartList = (json['cart'] as List?)
            ?.map((item) => Product.fromJson(item as Map<String, dynamic>))
            .toList() ??
        [];
    final favoritesList = (json['favorites'] as List?)
            ?.map((item) => Product.fromJson(item as Map<String, dynamic>))
            .toList() ??
        [];
    final ordersList = (json['orders'] as List?)
            ?.map((item) => Map<String, dynamic>.from(item as Map))
            .toList() ??
        [];
    final couponsList = (json['coupons'] as List?)
            ?.map((item) => item as String)
            .toList() ??
        ['WELCOME10', 'SPRING20', 'FREESHIP'];

    return UserProfile(
      email: json['email'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String? ?? '+94 77 123 4567',
      gender: json['gender'] as String? ?? 'Male',
      dob: json['dob'] as String? ?? '15 May 1995',
      address: json['address'] as String? ?? 'No. 45, Urban Edge Towers, Colombo 07, Sri Lanka',
      cart: cartList,
      favorites: favoritesList,
      orders: ordersList,
      coupons: couponsList,
      profileImagePath: json['profileImagePath'] as String?,
    );
  }
}

class Session {
  static SharedPreferences? _prefs;

  static final Map<String, UserProfile> _users = {
    'nameek@premium.com': UserProfile(
      email: 'nameek@premium.com',
      name: 'Mohammed Nameek',
      phone: '+94 77 123 4567',
      gender: 'Male',
      dob: '15 May 1995',
      address: 'No. 45, Urban Edge Towers, Colombo 07, Sri Lanka',
      orders: [
        {
          'id': 'UE1024',
          'date': '24 April 2026',
          'amount': 'LKR 12,400',
        },
        {
          'id': 'UE1025',
          'date': '25 April 2026',
          'amount': 'LKR 8,900',
        },
      ],
    ),
  };

  static UserProfile? currentUser;

  // Initialize SharedPreferences on Startup
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    
    // Check if there is a saved active user session
    final savedEmail = _prefs?.getString('current_user_email');
    if (savedEmail != null) {
      final savedData = _prefs?.getString('user_profile_$savedEmail');
      if (savedData != null) {
        try {
          final profileMap = jsonDecode(savedData) as Map<String, dynamic>;
          currentUser = UserProfile.fromJson(profileMap);
          _users[savedEmail] = currentUser!;
          return;
        } catch (e) {
          debugPrint('Error loading saved profile: $e');
        }
      }
    }
    
    // Default fallback: log in the default seed user nameek@premium.com
    login('nameek@premium.com');
  }

  // Save current active profile to SharedPreferences
  static void saveCurrentProfile() {
    if (currentUser == null || _prefs == null) return;
    try {
      final profileJson = jsonEncode(currentUser!.toJson());
      _prefs!.setString('user_profile_${currentUser!.email}', profileJson);
      _users[currentUser!.email] = currentUser!;
    } catch (e) {
      debugPrint('Error saving profile: $e');
    }
  }

  static void login(String email) {
    final cleanEmail = email.trim().toLowerCase();
    final searchEmail = cleanEmail.isEmpty ? 'nameek@premium.com' : cleanEmail;
    
    final savedData = _prefs?.getString('user_profile_$searchEmail');
    if (savedData != null) {
      try {
        final profileMap = jsonDecode(savedData) as Map<String, dynamic>;
        currentUser = UserProfile.fromJson(profileMap);
        _users[searchEmail] = currentUser!;
      } catch (e) {
        debugPrint('Error decoding profile: $e');
        _fallbackLogin(searchEmail);
      }
    } else {
      _fallbackLogin(searchEmail);
    }
    
    _prefs?.setString('current_user_email', searchEmail);
  }

  static void _fallbackLogin(String email) {
    if (!_users.containsKey(email)) {
      String displayName = email.split('@').first;
      displayName = displayName.split('.').map((s) {
        if (s.isEmpty) return '';
        return s[0].toUpperCase() + s.substring(1);
      }).join(' ');
      
      currentUser = UserProfile(
        email: email,
        name: displayName,
      );
      _users[email] = currentUser!;
    } else {
      currentUser = _users[email];
    }
    saveCurrentProfile();
  }

  static void registerAndLogin(String email, String name) {
    final cleanEmail = email.trim().toLowerCase();
    if (cleanEmail.isEmpty) return;
    
    currentUser = UserProfile(
      email: cleanEmail,
      name: name.trim().isEmpty 
          ? cleanEmail.split('@').first.toUpperCase() 
          : name.trim(),
    );
    _users[cleanEmail] = currentUser!;
    
    _prefs?.setString('current_user_email', cleanEmail);
    saveCurrentProfile();
  }

  static void logout() {
    currentUser = null;
    _prefs?.remove('current_user_email');
  }
}
