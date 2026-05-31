import 'user_profile.dart';

class Product {
  final int id;
  final String name;
  final int price;
  final String image;
  final String category;
  final String? selectedSize;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    this.selectedSize,
  });

  Product copy({String? size}) {
    return Product(
      id: id,
      name: name,
      price: price,
      image: image,
      category: category,
      selectedSize: size ?? selectedSize,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'category': category,
      'image': image,
      'selectedSize': selectedSize,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      price: json['price'] as int,
      category: json['category'] as String,
      image: json['image'] as String,
      selectedSize: json['selectedSize'] as String?,
    );
  }
}

final List<Product> products = [
  Product(id: 1, name: 'CALIFORNIA SWEATSHIRT', price: 4500, image: 'assets/sweatshirt.png', category: 'MENS'),
  Product(id: 2, name: 'RUGBY STRIPE POLO', price: 3800, image: 'assets/rugby.png', category: 'MENS'),
  Product(id: 3, name: 'ESSENTIAL HOODIE', price: 5200, image: 'assets/hoodie.png', category: 'ALL'),
  Product(id: 4, name: 'PREMIUM NAVY POLO', price: 3200, image: 'assets/polo.png', category: 'MENS'),
  Product(id: 5, name: 'LINEN STRIPED SHIRT', price: 4200, image: 'https://images.unsplash.com/photo-1593030761757-71fae45fa0e7?q=80&w=2580&auto=format&fit=crop', category: 'MENS'),



  Product(id: 6, name: 'MOMFIT DENIM', price: 5500, image: 'assets/denim.png', category: 'WOMENS'),
  Product(id: 7, name: 'SILK BLOUSE', price: 3400, image: 'https://images.unsplash.com/photo-1551163943-3f6a855d1153?q=80&w=2570&auto=format&fit=crop', category: 'WOMENS'),

  Product(id: 8, name: 'CARGO PANTS', price: 4800, image: 'assets/cargo.png', category: 'MENS'),
  Product(id: 9, name: 'FLORAL SUMMER DRESS', price: 6200, image: 'assets/striped.png', category: 'WOMENS'),
  Product(id: 10, name: 'URBAN BOMBER JACKET', price: 7500, image: 'assets/bomber.png', category: 'MENS'),
];

List<Product> get cart {
  if (Session.currentUser == null) {
    Session.login('nameek@premium.com');
  }
  return Session.currentUser!.cart;
}

List<Product> get favorites {
  if (Session.currentUser == null) {
    Session.login('nameek@premium.com');
  }
  return Session.currentUser!.favorites;
}

