import 'package:flutter/material.dart';
import 'package:newswiggy/core/router/app_router.dart';

class CategoryScreen extends StatelessWidget {
  final CategoryScreenArgs args;
  const CategoryScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(args.category.name)),
      body: Center(
        child: Text('Browsing products for: ${args.category.name}'),
      ),
    );
  }
}
