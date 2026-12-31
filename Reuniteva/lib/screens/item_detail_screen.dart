import 'package:flutter/material.dart';

import '../models/reuniteva_item.dart';
import '../themes/app_theme.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/status_badge.dart';

class ItemDetailScreen extends StatelessWidget {
  final ReunitevaItem item;
  final VoidCallback onMarkReunited;

  const ItemDetailScreen({
    super.key,
    required this.item,
    required this.onMarkReunited,
  });

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.id),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: ResponsiveContainer(
          maxWidth: 720,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: textTheme.headlineSmall,
                        ),
                      ),
                      const SizedBox(width: 12),
                      StatusBadge(status: item.status),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Text(
                      item.description,
                      style: textTheme.bodyLarge,
                    ),
                  ),
                  const Divider(height: 32),
                  _DetailRow(
                    icon: Icons.category_outlined,
                    label: 'Category',
                    value: item.category,
                  ),
                  const SizedBox(height: 14),
                  _DetailRow(
                    icon: Icons.location_on_rounded,
                    label: 'Location',
                    value: item.location,
                  ),
                  const SizedBox(height: 14),
                  _DetailRow(
                    icon: Icons.calendar_today_outlined,
                    label: 'Date Reported',
                    value: _formatDate(item.dateReported),
                  ),
                  const SizedBox(height: 14),
                  _DetailRow(
                    icon: Icons.person_outline_rounded,
                    label: 'Reported By',
                    value: item.reportedBy,
                  ),
                  const SizedBox(height: 14),
                  _DetailRow(
                    icon: Icons.email_outlined,
                    label: 'Contact',
                    value: item.contactInfo,
                  ),
                  if (item.status != ItemStatus.reunited) ...[
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () {
                          onMarkReunited();
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(Icons.handshake_rounded),
                        label: const Text('Mark as Reunited'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.softOrange,
                          foregroundColor: AppColors.navy,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: isDark ? AppColors.navyLight : AppColors.softOrangeLight,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 18,
            color: isDark ? AppColors.softOrange : AppColors.navy,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Text(value, style: textTheme.bodyLarge),
            ],
          ),
        ),
      ],
    );
  }
}
