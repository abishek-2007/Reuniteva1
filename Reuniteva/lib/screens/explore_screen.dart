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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Reports'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = ResponsiveLayout.gridColumns(constraints.maxWidth);
          return ResponsiveContainer(
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search by item, location, or category...',
                    prefixIcon: const Icon(Icons.search_rounded),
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
                const SizedBox(height: 12),
                Expanded(
                  child: items.isEmpty
                      ? Center(
                          child: Text(
                            'No matching reports found.',
                            style: Theme.of(context).textTheme.bodyLarge,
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
                            childAspectRatio: columns == 1 ? 2.1 : 1.55,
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
