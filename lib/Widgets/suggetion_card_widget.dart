import 'package:flutter/material.dart';
import 'package:gou/constants/color.dart';

class SuggestionCardWidget extends StatelessWidget {
  final String imageAsset;
  final String label;
  final VoidCallback onTap;

  const SuggestionCardWidget({
    super.key,
    required this.imageAsset,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 80,
            height: 80,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              color: kSecondaryColor2,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Image.asset(
                imageAsset,
                width: 48,
                height: 48,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 80,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
