import 'package:flutter/material.dart';

/// Reusable app bar widget with back button, title and optional subtitle.
///
/// Usage:
/// `CustomAppBar(title: 'Title', subtitle: 'Subtitle', onBack: () { ... })`
class CustomAppBar extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onBack;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.subtitle,
    this.onBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () {
              if (onBack != null) {
                onBack!();
                return;
              }
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              }
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.left,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            textAlign: TextAlign.left,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF7A7A7A),
            ),
          ),
        ],
      ],
    );
  }
}
