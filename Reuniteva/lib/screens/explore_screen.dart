import 'package:flutter/material.dart';

import '../models/reuniteva_item.dart';
import '../services/reuniteva_service.dart';
import '../themes/app_theme.dart';
import '../widgets/item_card.dart';
import '../widgets/responsive_layout.dart';

class ExploreScreen extends StatefulWidget {
  final ReunitevaService service;
  final ValueChanged<ReunitevaItem> onItemTap;

  const ExploreScreen({
    super.key,
    required this.service,
    required this.onItemTap,
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  ItemStatus? _selectedStatus;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.service.filterItems(
      query: _searchController.text,
      status: _selectedStatus,
    );
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Reports'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = ResponsiveLayout.gridColumns(constraints.maxWidth);
          return ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search by item, location, or category...',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.softOrangeDark,
                    ),
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.clear_rounded),
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: _selectedStatus == null,
                        onSelected: (_) =>
                            setState(() => _selectedStatus = null),
                      ),
                      const SizedBox(width: 8),
                      ...ItemStatus.values.map(
                        (status) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(status.label),
                            selected: _selectedStatus == status,
                            onSelected: (_) =>
                                setState(() => _selectedStatus = status),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${items.length} report${items.length == 1 ? '' : 's'} shown',
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: items.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: const BoxDecoration(
                                  color: AppColors.softOrangeLight,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.search_off_rounded,
                                  size: 32,
                                  color: AppColors.navy,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No matching reports found.',
                                style: textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Try adjusting your search or filter.',
                                style: textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.only(bottom: 24),
                          itemCount: items.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: columns == 1 ? 1.85 : 1.4,
                          ),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return ItemCard(
                              item: item,
                              onTap: () => widget.onItemTap(item),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
