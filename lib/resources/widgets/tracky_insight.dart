import 'package:flutter/material.dart';

import '/resources/widgets/mascot_widget.dart';

class TrackyInsight extends StatelessWidget {
  final int subscriptionCount;

  final double monthlySpending;

  const TrackyInsight({
    super.key,

    required this.subscriptionCount,

    required this.monthlySpending,
  });

  String getMessage() {
    if (subscriptionCount == 0) {
      return "Hey! You don't have any subscription yet.\nLet's add your first one!";
    }

    if (monthlySpending > 500000) {
      return "Your subscription spending is getting high.\nLet's review your plans!";
    }

    return "Great! Your subscription spending\nis under control.";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),

        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [
          const MascotWidget(size: 55),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              getMessage(),

              style: const TextStyle(
                color: Color(0xFF183B56),

                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
