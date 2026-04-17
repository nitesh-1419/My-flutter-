import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../core/api/api_service.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  List<Product> get premiumProducts => _products.where((p) => p.isPremium).toList();
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    _products = await ApiService.fetchProducts();
    _isLoading = false;
    notifyListeners();
  }
}
