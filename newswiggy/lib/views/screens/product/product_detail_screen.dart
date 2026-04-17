import 'package:flutter/material.dart';
import 'package:newswiggy/core/router/app_router.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductDetailArgs args;
  const ProductDetailScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(args.product.name)),
      body: Center(
        child: Text('Detailed view for product: ${args.product.name}'),
      ),
    );
  }
}