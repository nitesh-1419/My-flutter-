import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newswiggy/core/router/app_router.dart';
import 'package:newswiggy/viewmodels/auth_viewmodel.dart';

class OtpScreen extends ConsumerWidget {
  final OtpScreenArgs args;
  const OtpScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('OTP sent to: ${args.identifier}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: 'Enter 6-digit OTP'),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await ref.read(authProvider.notifier).login(args.identifier);
                  if (context.mounted) Navigator.pushReplacementNamed(context, AppRouter.home);
                },
                child: const Text('VERIFY & PROCEED'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}