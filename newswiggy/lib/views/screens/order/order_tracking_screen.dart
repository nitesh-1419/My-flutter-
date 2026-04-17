import 'package:flutter/material.dart';
import 'package:newswiggy/core/router/app_router.dart';

class OrderTrackingScreen extends StatelessWidget {
  final TrackingScreenArgs args;
  const OrderTrackingScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Track Order')),
      body: Center(
        child: Text('Tracking live location for order: ${args.order.id}'),
      ),
    );
  }
}