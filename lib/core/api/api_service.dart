import '../../models/product_model.dart';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com';

  static Future<List<Product>> fetchProducts() async {
    try {
      // Return the curated grocery list directly to avoid showing unrelated clothing items
      return _mockInstamartProducts();
    } catch (e) {
      return _mockInstamartProducts();
    }
  }

  static List<Product> _mockInstamartProducts() => [
    
    Product(id: '2', name: 'Avocado Fresh 1pc', image: 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?auto=format&w=300', price: 89, category: 'Fruits', rating: 4.7, reviews: 89, isPremium: false),
    Product(id: '3', name: 'Blueberries 125g', image: 'https://images.unsplash.com/photo-1498557850523-fd3d118b962e?auto=format&w=300', price: 199, category: 'Fruits', rating: 4.8, reviews: 234, isPremium: true),
    Product(id: '4', name: 'Artisan Bread 500g', image: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&w=300', price: 149, category: 'Bakery', rating: 4.7, reviews: 156, isPremium: true),
    Product(id: '5', name: 'Organic Carrots 500g', image: 'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?auto=format&w=300', price: 45, category: 'Vegetables', rating: 4.6, reviews: 78, isPremium: false),
    Product(id: '6', name: 'Dark Chocolate 100g', image: 'https://images.unsplash.com/photo-1511381939415-e44015466834?auto=format&w=300', price: 179, category: 'Sweets', rating: 4.9, reviews: 345, isPremium: true),
    Product(id: '7', name: 'Premium Coffee 250g', image: 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&w=300', price: 399, category: 'Beverages', rating: 4.8, reviews: 567, isPremium: true),
    Product(id: '8', name: 'Gourmet Cookies 200g', image: 'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&w=300', price: 129, category: 'Bakery', rating: 4.7, reviews: 234, isPremium: true),
   
    Product(id: '10', name: 'Organic Eggs 6pc', image: 'https://images.unsplash.com/photo-1498654077810-12c21d4d6dc3?auto=format&w=300', price: 79, category: 'Dairy', rating: 4.6, reviews: 123, isPremium: false),
    Product(id: '11', name: 'Premium Apples 1kg', image: 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&w=400', price: 159, category: 'Fruits', rating: 4.9, reviews: 278, isPremium: true),
    Product(id: '12', name: 'Luxury Oranges 1kg', image: 'https://images.unsplash.com/photo-1557800636-894a64c1696f?auto=format&w=400', price: 129, category: 'Fruits', rating: 4.8, reviews: 189, isPremium: true),
    Product(id: '13', name: 'Grapes Premium 500g', image: 'https://images.unsplash.com/photo-1533616688419-b7a585564566?auto=format&w=400', price: 199, category: 'Fruits', rating: 4.7, reviews: 167, isPremium: true),
    Product(id: '14', name: 'Premium Strawberries 250g', image: 'https://images.unsplash.com/photo-1518635017498-87f514b751ba?auto=format&w=400', price: 279, category: 'Fruits', rating: 4.9, reviews: 412, isPremium: true),
    Product(id: '15', name: 'Exotic Mango 1kg', image: 'https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&w=400', price: 199, category: 'Fruits', rating: 4.8, reviews: 234, isPremium: true),
    Product(id: '16', name: 'Pineapple Crown 1pc', image: 'https://images.unsplash.com/photo-1587883012610-e3df17d41270?auto=format&w=400', price: 99, category: 'Fruits', rating: 4.6, reviews: 156, isPremium: true),
    Product(id: '17', name: 'Artisan Cheese 200g', image: 'https://images.unsplash.com/photo-1452195100486-9cc805987862?auto=format&w=400', price: 349, category: 'Dairy', rating: 4.9, reviews: 278, isPremium: true),
    Product(id: '18', name: 'Ghee Jar Premium 500ml', image: 'https://images.unsplash.com/photo-1589985270826-4b7bb135bc9d?auto=format&w=400', price: 449, category: 'Dairy', rating: 4.9, reviews: 345, isPremium: true),
    Product(id: '19', name: 'Ice Cream Premium 500ml', image: 'https://images.unsplash.com/photo-1501443762994-82bd5dace89a?auto=format&w=400', price: 199, category: 'Dairy', rating: 4.8, reviews: 456, isPremium: true),
    Product(id: '20', name: 'Cheese Luxury Slice', image: 'https://images.unsplash.com/photo-1552767059-ce182ead6c1b?auto=format&w=400', price: 129, category: 'Dairy', rating: 4.7, reviews: 234, isPremium: true),
  ];
}
