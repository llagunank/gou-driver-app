import 'package:flutter/material.dart';
import 'package:gou/constants/color.dart';

class DriverStatsWidget extends StatelessWidget {
  final int tripsCount;
  final double distanceKm;

  const DriverStatsWidget({
    super.key,
    required this.tripsCount,
    required this.distanceKm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: kSecondaryColor,  // Color azul para fondo
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
           _buildStatItem(
            value: tripsCount.toString(),
          ),
          
          // Separador
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              width: 1,
              height: 18,
              color: Colors.white,
            ),
          ),
          
          // Sección de distancia
          _buildStatItem(
            value: '${distanceKm.toStringAsFixed(0)} km',
            // label: 'recorrido',
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    // required IconData icon,
    required String value,
    // required String label,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon(icon, color: Colors.white, size: 20),
        // const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }
}