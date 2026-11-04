
import 'package:flutter/material.dart';

class TermsSection<T> extends StatelessWidget {
  final T data;
  final String title;
  final String description;

  const TermsSection({
    super.key,
    required this.data,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              height: 1.7,
              color: Color(0xFF333333),
            ),
          ),
        ],
      ),
    );
  }
}
