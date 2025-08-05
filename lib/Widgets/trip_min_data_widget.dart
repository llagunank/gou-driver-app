import 'package:flutter/material.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/constants/color.dart';

class TripMinDataWidget extends StatelessWidget {
  const TripMinDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.access_time, color: kSecondaryColor, size: 20),
                const SizedBox(width: 8),
                MyText(
                  text: '14 min',
                  size: 22,
                  weight: FontWeight.w600,
                  color: kBlackColor2,
                ),
                const SizedBox(width: 24),
                Icon(Icons.directions_car, color: kSecondaryColor, size: 20),
                const SizedBox(width: 8),
                MyText(
                  text: '4.7 km',
                  size: 22,
                  weight: FontWeight.w600,
                  color: kBlackColor2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
