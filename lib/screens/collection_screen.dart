import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/user_profile.dart';
import 'detail_screen.dart';
import 'cart_screen.dart';

class CollectionsOverviewScreen extends StatelessWidget {
  const CollectionsOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('COLLECTIONS', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, letterSpacing: 1.5, fontSize: 18)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _largeCollectionItem(context, 'URBAN COMFORT', 'assets/sweatshirt.png'),
          const SizedBox(height: 20),
          _largeCollectionItem(context, 'STRIPE SERIES', 'assets/striped.png'),
          const SizedBox(height: 20),
          _largeCollectionItem(context, 'DENIM DAYS', 'assets/denim.png'),
        ],
      ),
    );
  }

  Widget _largeCollectionItem(BuildContext context, String title, String image) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CollectionDetailScreen(title: title))),
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent]),
          ),
          padding: const EdgeInsets.all(20),
          alignment: Alignment.bottomLeft,
          child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
        ),
      ),
    );
  }
}

class CollectionDetailScreen extends StatelessWidget {
  final String title;
  const CollectionDetailScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final List<Product> collectionProducts;
    if (title == 'URBAN COMFORT') {
      collectionProducts = products.where((p) => p.name.contains('SWEATSHIRT') || p.name.contains('HOODIE') || p.name.contains('BOMBER')).toList();
    } else if (title == 'STRIPE SERIES') {
      collectionProducts = products.where((p) => p.name.contains('STRIPE') || p.name.contains('STRIPED') || p.name.contains('SUMMER')).toList();
    } else if (title == 'DENIM DAYS') {
      collectionProducts = products.where((p) => p.name.contains('DENIM') || p.name.contains('CARGO')).toList();
    } else {
      collectionProducts = products;
    }

    final displayProducts = collectionProducts.isEmpty ? products : collectionProducts;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: Text(title, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: displayProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  final p = displayProducts[index];
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(product: p))),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: p.image.startsWith('http')
                                    ? NetworkImage(p.image) as ImageProvider
                                    : AssetImage(p.image),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          p.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.black87),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'LKR ${p.price}',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.black54),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                for (var p in displayProducts) {
                  if (!cart.any((x) => x.id == p.id)) {
                    cart.add(p.copy(size: 'L'));
                  }
                }
                Session.saveCurrentProfile();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('All collection items added to bag!', style: TextStyle(fontWeight: FontWeight.w600)),
                    backgroundColor: Colors.black,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                elevation: 0,
              ),
              child: const Text('ADD ALL TO BAG', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.5, fontSize: 13)),
            ),
          ],
        ),
      ),
    );
  }
}
