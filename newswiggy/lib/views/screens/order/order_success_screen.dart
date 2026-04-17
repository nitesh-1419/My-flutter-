import 'package:flutter/material.dart';
import 'package:newswiggy/core/router/app_router.dart';

class OrderSuccessScreen extends StatelessWidget {
  final OrderSuccessArgs args;
  const OrderSuccessScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 16),
            Text('Order Placed Successfully!', style: Theme.of(context).textTheme.headlineSmall),
            Text('Order ID: ${args.order.id}'),
          ],
        ),
      ),
    );
  }
}