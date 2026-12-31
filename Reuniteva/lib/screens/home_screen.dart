import 'package:flutter/material.dart';

import '../models/reuniteva_item.dart';
import '../services/reuniteva_service.dart';
import '../themes/app_theme.dart';
import '../widgets/item_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/stat_card.dart';

class HomeScreen extends StatelessWidget {
  final ReunitevaService service;
  final ValueChanged<ReunitevaItem> onItemTap;
  final VoidCallback onNavigateToExplore;
  final VoidCallback onNavigateToReport;

  const HomeScreen({
    super.key,
    required this.service,
    required this.onItemTap,
    required this.onNavigateToExplore,
    required this.onNavigateToReport,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final items = service.allItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reuniteva'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.icon(
              onPressed: onNavigateToReport,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Report'),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = ResponsiveLayout.gridColumns(constraints.maxWidth);
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: ResponsiveContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [
                          colorScheme.primary,
                          colorScheme.secondary,
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reconnect what matters.',
                          style: textTheme.headlineSmall?.copyWith(
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Report lost or found belongings and help your community reunite them quickly.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onPrimary.withValues(alpha: 0.9),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          children: [
                            FilledButton.tonal(
                              onPressed: onNavigateToExplore,
                              child: const Text('Browse Reports'),
                            ),
                            OutlinedButton(
                              onPressed: onNavigateToReport,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: colorScheme.onPrimary,
                                side: BorderSide(color: colorScheme.onPrimary),
                              ),
                              child: const Text('Submit Item'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  GridView.count(
                    crossAxisCount: columns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: columns == 1 ? 3.8 : 2.6,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      StatCard(
                        label: 'Lost Reports',
                        value: service.countByStatus(ItemStatus.lost).toString(),
                        icon: Icons.search_rounded,
                        color: AppColors.lost,
                      ),
                      StatCard(
                        label: 'Found Items',
                        value:
                            service.countByStatus(ItemStatus.found).toString(),
                        icon: Icons.verified_outlined,
                        color: AppColors.found,
                      ),
                      StatCard(
                        label: 'Reunited',
                        value: service
                            .countByStatus(ItemStatus.reunited)
                            .toString(),
                        icon: Icons.handshake_rounded,
                        color: AppColors.reunited,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Activity',
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: onNavigateToExplore,
                        child: const Text('See all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  GridView.builder(
                    itemCount: items.take(4).length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: columns == 1 ? 2.1 : 1.55,
                    ),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return ItemCard(
                        item: item,
                        onTap: () => onItemTap(item),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
