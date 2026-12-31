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
    final textTheme = Theme.of(context).textTheme;
    final items = service.allItems;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.navy,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.hub_rounded,
                color: AppColors.softOrange,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            const Text('Reuniteva'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: FilledButton.icon(
              onPressed: onNavigateToReport,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.softOrange,
                foregroundColor: AppColors.navy,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              ),
              icon: const Icon(Icons.add_rounded, size: 18),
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
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.navy,
                          AppColors.navyLight,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.navy.withValues(alpha: 0.22),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.softOrange.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color:
                                  AppColors.softOrange.withValues(alpha: 0.45),
                            ),
                          ),
                          child: const Text(
                            'Community Lost & Found',
                            style: TextStyle(
                              color: AppColors.softOrange,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Reconnect what matters.',
                          style: textTheme.headlineMedium?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Report lost or found belongings with clear details so your community can bring them back safely.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.white.withValues(alpha: 0.85),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          children: [
                            FilledButton.icon(
                              onPressed: onNavigateToExplore,
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.softOrange,
                                foregroundColor: AppColors.navy,
                              ),
                              icon: const Icon(Icons.explore_rounded, size: 18),
                              label: const Text('Browse Reports'),
                            ),
                            OutlinedButton.icon(
                              onPressed: onNavigateToReport,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.white,
                                side: BorderSide(
                                  color: AppColors.white.withValues(alpha: 0.6),
                                ),
                              ),
                              icon: const Icon(Icons.add_box_outlined, size: 18),
                              label: const Text('Submit Item'),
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
                    childAspectRatio: columns == 1 ? 3.9 : 2.5,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      StatCard(
                        label: 'Lost Reports',
                        value:
                            service.countByStatus(ItemStatus.lost).toString(),
                        icon: Icons.search_rounded,
                        color: AppColors.softOrangeDark,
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
                        style: textTheme.titleLarge,
                      ),
                      TextButton.icon(
                        onPressed: onNavigateToExplore,
                        icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                        label: const Text('See all'),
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
                      childAspectRatio: columns == 1 ? 1.85 : 1.4,
                    ),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return ItemCard(
                        item: item,
                        onTap: () => onItemTap(item),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
