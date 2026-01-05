import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

/// Circular progress indicator widget showing overall progress
class ProgressCircle extends StatelessWidget {
  final int currentDay;
  final int totalDays;
  final int completedDays;

  const ProgressCircle({
    super.key,
    required this.currentDay,
    required this.totalDays,
    required this.completedDays,
  });

  @override
  Widget build(BuildContext context) {
    double percentage = completedDays / totalDays;

    return CircularPercentIndicator(
      radius: 100.0,
      lineWidth: 15.0,
      animation: true,
      animationDuration: 1200,
      percent: percentage,
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Day $currentDay / $currentDay-kun',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC0392B), // Imperial Red
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'of 90 / 90 kundan',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Text(
            '${(percentage * 100).toStringAsFixed(0)}%',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFFD4AF37), // Gold
            ),
          ),
        ],
      ),
      circularStrokeCap: CircularStrokeCap.round,
      progressColor: const Color(0xFFC0392B), // Imperial Red
      backgroundColor: const Color(0xFFE8E8E8),
      footer: Padding(
        padding: const EdgeInsets.only(top: 16.0),
        child: Text(
          'Completed: $completedDays days / $completedDays kun bajarildi',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
