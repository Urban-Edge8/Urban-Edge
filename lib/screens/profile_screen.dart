import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../models/user_profile.dart';
import '../models/product.dart';
import 'login_screen.dart';
import 'profile_detail_screens.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final user = Session.currentUser;
    final name = user?.name.toUpperCase() ?? 'GUEST';
    final email = user?.email ?? 'guest@premium.com';
    final ordersCount = user?.orders.length.toString() ?? '0';
    final wishlistCount = favorites.length.toString();
    final couponsCount = user?.coupons.length.toString() ?? '0';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MY ACCOUNT',
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2,
                            color: Colors.black38,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'PROFILE',
                          style: GoogleFonts.outfit(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => _showActionFeedback(context, 'Settings'),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.03),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(CupertinoIcons.settings, color: Colors.black, size: 20),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // Profile Info
                Center(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black, width: 2),
                              image: DecorationImage(
                                image: _getProfileImage(user),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () => _pickProfileImage(context),
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.edit, color: Colors.white, size: 14),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        name,
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        email,
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          color: Colors.black38,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Stats Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(context, 'ORDERS', ordersCount),
                    _buildStatDivider(),
                    _buildStatItem(context, 'WISHLIST', wishlistCount),
                    _buildStatDivider(),
                    _buildStatItem(context, 'COUPONS', couponsCount),
                  ],
                ),

                const SizedBox(height: 40),

                // Settings Menu
                _buildMenuSection('ACCOUNT SETTINGS', [
                  _buildMenuItem(context, CupertinoIcons.person, 'Personal Information'),
                  _buildMenuItem(context, CupertinoIcons.location, 'Shipping Address'),
                  _buildMenuItem(context, CupertinoIcons.creditcard, 'Payment Methods'),
                  _buildMenuItem(context, CupertinoIcons.bag_badge_plus, 'Order History'),
                ]),

                const SizedBox(height: 30),

                _buildMenuSection('SUPPORT', [
                  _buildMenuItem(context, CupertinoIcons.question_circle, 'Help Center'),
                  _buildMenuItem(context, CupertinoIcons.shield_lefthalf_fill, 'Privacy Policy'),
                ]),

                const SizedBox(height: 40),

                // Logout Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _showLogoutDialog(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'LOGOUT',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String label, String value) {
    return GestureDetector(
      onTap: () {
        String screenTitle = label == 'ORDERS' ? 'Order History' : (label == 'WISHLIST' ? 'Wishlist' : 'Coupons');
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProfileDetailScreen(title: screenTitle)),
        ).then((_) {
          if (mounted) setState(() {});
        });
      },
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Colors.black,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
              color: Colors.black38,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(
      height: 30,
      width: 1,
      color: Colors.black12,
    );
  }

  Widget _buildMenuSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
            color: Colors.black38,
          ),
        ),
        const SizedBox(height: 15),
        ...items,
      ],
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProfileDetailScreen(title: title)),
            ).then((_) {
              if (mounted) setState(() {});
            });
          },
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
            ),
            child: Row(
              children: [
                Icon(icon, size: 20, color: Colors.black87),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const Spacer(),
                const Icon(CupertinoIcons.chevron_right, size: 14, color: Colors.black26),
              ],
            ),
          ),
        ),
      ),
    );
  }

  ImageProvider _getProfileImage(UserProfile? user) {
    if (user?.profileImagePath != null && File(user!.profileImagePath!).existsSync()) {
      return FileImage(File(user.profileImagePath!));
    }
    return const NetworkImage('https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=2574&auto=format&fit=crop');
  }

  void _pickProfileImage(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'CHANGE PROFILE PHOTO',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                _imagePickerOption(
                  context: ctx,
                  icon: CupertinoIcons.photo,
                  label: 'Choose from Gallery',
                  source: ImageSource.gallery,
                ),
                const SizedBox(height: 12),
                _imagePickerOption(
                  context: ctx,
                  icon: CupertinoIcons.camera,
                  label: 'Take a Photo',
                  source: ImageSource.camera,
                ),
                if (Session.currentUser?.profileImagePath != null) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          Session.currentUser?.profileImagePath = null;
                        });
                        Session.saveCurrentProfile();
                        Navigator.pop(ctx);
                      },
                      style: TextButton.styleFrom(foregroundColor: Colors.red),
                      child: Text(
                        'Remove Current Photo',
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _imagePickerOption({
    required BuildContext context,
    required IconData icon,
    required String label,
    required ImageSource source,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () async {
          Navigator.pop(context);
          final picker = ImagePicker();
          final XFile? image = await picker.pickImage(
            source: source,
            maxWidth: 512,
            maxHeight: 512,
            imageQuality: 85,
          );
          if (image != null && mounted) {
            setState(() {
              Session.currentUser?.profileImagePath = image.path;
            });
            Session.saveCurrentProfile();
            if (mounted) {
              ScaffoldMessenger.of(this.context).showSnackBar(
                SnackBar(
                  content: Text('Profile photo updated!', style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
                  backgroundColor: Colors.black,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          }
        },
        icon: Icon(icon, size: 20),
        label: Text(
          label,
          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black.withValues(alpha: 0.05),
          foregroundColor: Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }

  void _showActionFeedback(BuildContext context, String action) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$action coming soon...',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.black,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text(
          'LOGOUT',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800),
        ),
        content: Text(
          'Are you sure you want to logout from Urban Edge?',
          style: GoogleFonts.outfit(),
        ),
        actions: [
          CupertinoDialogAction(
            child: Text('Cancel', style: GoogleFonts.outfit(color: Colors.black)),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Session.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen(showCreateAccount: true)),
                (route) => false,
              );
            },
            child: Text('Logout', style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
