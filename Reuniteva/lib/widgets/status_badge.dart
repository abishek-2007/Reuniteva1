import 'package:flutter/material.dart';

import '../models/reuniteva_item.dart';
import '../themes/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final ItemStatus status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  Color _colorForStatus() {
    switch (status) {
      case ItemStatus.lost:
        return AppColors.lost;
      case ItemStatus.found:
        return AppColors.found;
      case ItemStatus.reunited:
        return AppColors.reunited;
    }
  }

  IconData _iconForStatus() {
    switch (status) {
      case ItemStatus.lost:
        return Icons.search_rounded;
      case ItemStatus.found:
        return Icons.check_circle_outline_rounded;
      case ItemStatus.reunited:
        return Icons.handshake_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorForStatus();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_iconForStatus(), size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
