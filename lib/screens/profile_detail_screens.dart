import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/user_profile.dart';

class ProfileDetailScreen extends StatefulWidget {
  final String title;
  const ProfileDetailScreen({super.key, required this.title});

  @override
  State<ProfileDetailScreen> createState() => _ProfileDetailScreenState();
}

class _ProfileDetailScreenState extends State<ProfileDetailScreen> {
  bool _isEditing = false;
  
  // Controllers
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _genderController;
  late TextEditingController _dobController;
  late TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    final user = Session.currentUser;
    _nameController = TextEditingController(text: user?.name);
    _phoneController = TextEditingController(text: user?.phone);
    _genderController = TextEditingController(text: user?.gender);
    _dobController = TextEditingController(text: user?.dob);
    _addressController = TextEditingController(text: user?.address);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _genderController.dispose();
    _dobController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    setState(() {
      final user = Session.currentUser;
      if (user != null) {
        user.name = _nameController.text;
        user.phone = _phoneController.text;
        user.gender = _genderController.text;
        user.dob = _dobController.text;
        user.address = _addressController.text;
      }
      _isEditing = false;
    });
    Session.saveCurrentProfile();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Profile updated successfully!', style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.black,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.title.toUpperCase(),
          style: GoogleFonts.outfit(
            color: Colors.black,
            fontWeight: FontWeight.w900,
            fontSize: 16,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        actions: [
          if ((widget.title == 'Personal Information' || widget.title == 'Shipping Address') && _isEditing)
            IconButton(
              icon: const Icon(CupertinoIcons.check_mark, color: Colors.black),
              onPressed: _saveProfile,
            ),
        ],
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    switch (widget.title) {
      case 'Personal Information':
        return _buildPersonalInfo();
      case 'Shipping Address':
        return _buildShippingAddress();
      case 'Payment Methods':
        return _buildPaymentMethods();
      case 'Order History':
        return _buildOrderHistory();
      case 'Help Center':
        return _buildHelpCenter();
      default:
        return const Center(child: Text('Coming Soon'));
    }
  }

  Widget _buildPersonalInfo() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          _buildInfoField('FULL NAME', _nameController, _isEditing),
          _buildInfoField('EMAIL', TextEditingController(text: Session.currentUser?.email), false), // Email cannot be edited
          _buildInfoField('PHONE', _phoneController, _isEditing),
          _buildInfoField('GENDER', _genderController, _isEditing),
          _buildInfoField('DATE OF BIRTH', _dobController, _isEditing),
          const SizedBox(height: 30),
          _buildActionButton(
            _isEditing ? 'SAVE CHANGES' : 'EDIT INFORMATION',
            onPressed: () {
              if (_isEditing) {
                _saveProfile();
              } else {
                setState(() => _isEditing = true);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildShippingAddress() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          if (_isEditing)
            TextField(
              controller: _addressController,
              maxLines: 3,
              style: GoogleFonts.outfit(color: Colors.black, fontSize: 16),
              decoration: InputDecoration(
                labelText: 'SHIPPING ADDRESS',
                labelStyle: GoogleFonts.outfit(fontSize: 10, color: Colors.black38, fontWeight: FontWeight.w700, letterSpacing: 1),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.black)),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
              ),
              child: Row(
                children: [
                  const Icon(CupertinoIcons.location_solid, color: Colors.black),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(_addressController.text, style: GoogleFonts.outfit(fontSize: 14)),
                  ),
                  const Icon(CupertinoIcons.check_mark_circled_solid, color: Colors.black, size: 20),
                ],
              ),
            ),
          const SizedBox(height: 30),
          _buildActionButton(
            _isEditing ? 'SAVE ADDRESS' : 'EDIT ADDRESS',
            onPressed: () {
              if (_isEditing) {
                _saveProfile();
              } else {
                setState(() => _isEditing = true);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethods() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          _buildPaymentCard('VISA', '**** **** **** 4242', '05/26'),
          const SizedBox(height: 15),
          _buildPaymentCard('MASTER', '**** **** **** 1111', '08/25'),
          const SizedBox(height: 30),
          _buildActionButton('ADD NEW CARD', onPressed: () {}),
        ],
      ),
    );
  }

  Widget _buildOrderHistory() {
    final orders = Session.currentUser?.orders ?? [];
    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(CupertinoIcons.bag, size: 64, color: Colors.black12),
            const SizedBox(height: 16),
            Text(
              'No orders placed yet',
              style: GoogleFonts.outfit(fontSize: 16, color: Colors.black38, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.03),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(CupertinoIcons.bag, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ORDER #${order['id']}', style: GoogleFonts.outfit(fontWeight: FontWeight.w800)),
                    Text(order['date'] ?? '', style: GoogleFonts.outfit(color: Colors.black38, fontSize: 12)),
                  ],
                ),
              ),
              Text(order['amount'] ?? '', style: GoogleFonts.outfit(fontWeight: FontWeight.w900)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHelpCenter() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildFaqItem('How do I track my order?'),
        _buildFaqItem('What is your return policy?'),
        _buildFaqItem('Do you offer international shipping?'),
        _buildFaqItem('How can I use my coupons?'),
        const SizedBox(height: 40),
        _buildActionButton('CONTACT SUPPORT', onPressed: () {}),
      ],
    );
  }

  Widget _buildInfoField(String label, TextEditingController controller, bool editable) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.outfit(fontSize: 10, color: Colors.black38, fontWeight: FontWeight.w700, letterSpacing: 1)),
          const SizedBox(height: 4),
          if (editable)
            TextField(
              controller: controller,
              style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 15),
              decoration: const InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
              ),
            )
          else
            Text(controller.text, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildPaymentCard(String type, String number, String expiry) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const Icon(CupertinoIcons.creditcard, color: Colors.white),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(type, style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w800)),
                Text(number, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          Text(expiry, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(child: Text(question, style: GoogleFonts.outfit(fontWeight: FontWeight.w600))),
          const Icon(CupertinoIcons.add, size: 16, color: Colors.black26),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, {required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        child: Text(label, style: GoogleFonts.outfit(fontWeight: FontWeight.w800, letterSpacing: 1.5, fontSize: 12, color: Colors.white)),
      ),
    );
  }
}
