import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/route_stop.dart';

class RouteTimelineTile extends StatelessWidget {
  final RouteStop stop;
  final bool isLast;

  const RouteTimelineTile({
    super.key,
    required this.stop,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final color = stop.isCurrent ? AppColors.success : AppColors.primary;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 28,
          child: Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 42,
                  color: AppColors.border,
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Text(
              stop.name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: stop.isCurrent ? FontWeight.w700 : FontWeight.w500,
                color: stop.isCurrent
                    ? AppColors.textPrimary
                    : AppColors.textPrimary,
              ),
            ),
          ),
        ),
        Text(
          stop.time,
          style: const TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
        )
      ],
    );
  }
}