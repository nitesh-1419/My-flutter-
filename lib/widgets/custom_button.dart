import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isOutlined;
  final double? height;
  final IconData? icon;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
    this.height,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: height ?? 42,
      width: double.infinity,
      child: icon == null
          ? FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor:
                    isOutlined ? Colors.transparent : colorScheme.primary,
                foregroundColor:
                    isOutlined ? colorScheme.primary : Colors.white,
                elevation: isOutlined ? 0 : 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: isOutlined
                      ? BorderSide(color: colorScheme.primary, width: 1.5)
                      : BorderSide.none,
                ),
              ),
              child: Text(
                text,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            )
          : FilledButton.icon(
              onPressed: onPressed,
              icon: Icon(icon),
              style: FilledButton.styleFrom(
                backgroundColor:
                    isOutlined ? Colors.transparent : colorScheme.primary,
                foregroundColor:
                    isOutlined ? colorScheme.primary : Colors.white,
                elevation: isOutlined ? 0 : 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: isOutlined
                      ? BorderSide(color: colorScheme.primary, width: 1.5)
                      : BorderSide.none,
                ),
              ),
              label: Text(
                text,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
    );
  }
}
