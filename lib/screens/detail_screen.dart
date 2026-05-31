import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';
import '../models/user_profile.dart';
import '../utils/colors.dart';
import 'cart_screen.dart';

class DetailScreen extends StatefulWidget {
  final Product product;
  const DetailScreen({super.key, required this.product});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String selectedSize = 'L';

  @override
  Widget build(BuildContext context) {
    bool isFavorited = favorites.contains(widget.product);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.arrow_back, color: AppColors.primary, size: 18)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                isFavorited ? Icons.favorite : Icons.favorite_border,
                color: isFavorited ? Colors.red : AppColors.primary,
                size: 18,
              ),
            ),
            onPressed: () {
              setState(() {
                if (isFavorited) {
                  favorites.remove(widget.product);
                } else {
                  favorites.add(widget.product);
                }
              });
              Session.saveCurrentProfile();
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Stack(
        children: [
          // Background Image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.55,
            child: Hero(
              tag: 'product_${widget.product.id}',
              child: Image(
                image: widget.product.image.startsWith('http') 
                    ? NetworkImage(widget.product.image) as ImageProvider
                    : AssetImage(widget.product.image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          // Scrollable Info Card
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.5),
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 20,
                        offset: Offset(0, -10),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              widget.product.name,
                              style: GoogleFonts.outfit(
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ),
                          Text(
                            'LKR ${widget.product.price}',
                            style: GoogleFonts.outfit(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'DESIGNED FOR COMFORT',
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'A timeless silhouette crafted from premium sustainable fabrics. This piece features a relaxed fit and meticulous detailing that defines the Urban Edge aesthetic.',
                        style: GoogleFonts.outfit(
                          color: Colors.black54,
                          height: 1.6,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 35),
                      Text(
                        'SELECT SIZE',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: ['S', 'M', 'L', 'XL'].map((s) => _sizeOption(s, s == selectedSize)).toList(),
                      ),
                      const SizedBox(height: 40),
                      
                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                cart.add(widget.product.copy(size: selectedSize));
                                Session.saveCurrentProfile();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: AppColors.primary,
                                    content: Text(
                                      '${widget.product.name} (Size: $selectedSize) added to your bag',
                                      style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                                    ),
                                    behavior: SnackBarBehavior.floating,
                                  )
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: AppColors.primary,
                                minimumSize: const Size(double.infinity, 60),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                  side: const BorderSide(color: AppColors.primary, width: 1.5),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                'ADD TO BAG',
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                final item = widget.product.copy(size: selectedSize);
                                if (!cart.any((x) => x.id == item.id && x.selectedSize == item.selectedSize)) {
                                  cart.add(item);
                                  Session.saveCurrentProfile();
                                }
                                Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                minimumSize: const Size(double.infinity, 60),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                                elevation: 5,
                                shadowColor: AppColors.primary.withValues(alpha: 0.3),
                              ),
                              child: Text(
                                'BUY NOW',
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                  letterSpacing: 1.2,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sizeOption(String label, bool active) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedSize = label;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 15),
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: active ? AppColors.primary : Colors.black12),
        ),
        child: Center(
          child: Text(
            label, 
            style: TextStyle(
              fontWeight: FontWeight.w900, 
              color: active ? Colors.white : AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
