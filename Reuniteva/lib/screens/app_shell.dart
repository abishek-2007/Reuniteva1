import 'package:flutter/material.dart';

import '../models/reuniteva_item.dart';
import '../services/reuniteva_service.dart';
import '../themes/app_theme.dart';
import '../widgets/responsive_layout.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'item_detail_screen.dart';
import 'profile_screen.dart';
import 'report_screen.dart';

class AppShell extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const AppShell({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final ReunitevaService _service = ReunitevaService.instance;
  int _selectedIndex = 0;

  void _openItemDetail(ReunitevaItem item) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ItemDetailScreen(
          item: item,
          onMarkReunited: () {
            setState(() {
              _service.markReunited(item.id);
            });
          },
        ),
      ),
    );
  }

  void _handleItemCreated() {
    setState(() {
      _selectedIndex = 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle_rounded, color: AppColors.softOrange),
            SizedBox(width: 10),
            Text('Report submitted successfully.'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = ResponsiveLayout.isCompact(context);
    final screens = [
      HomeScreen(
        service: _service,
        onItemTap: _openItemDetail,
        onNavigateToExplore: () => setState(() => _selectedIndex = 1),
        onNavigateToReport: () => setState(() => _selectedIndex = 2),
      ),
      ExploreScreen(
        service: _service,
        onItemTap: _openItemDetail,
      ),
      ReportScreen(
        service: _service,
        onSubmitted: _handleItemCreated,
      ),
      ProfileScreen(
        user: _service.currentUser,
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
      ),
    ];

    const destinations = [
      NavigationDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home_rounded),
        label: 'Home',
      ),
      NavigationDestination(
        icon: Icon(Icons.explore_outlined),
        selectedIcon: Icon(Icons.explore_rounded),
        label: 'Explore',
      ),
      NavigationDestination(
        icon: Icon(Icons.add_circle_outline_rounded),
        selectedIcon: Icon(Icons.add_circle_rounded),
        label: 'Report',
      ),
      NavigationDestination(
        icon: Icon(Icons.person_outline_rounded),
        selectedIcon: Icon(Icons.person_rounded),
        label: 'Profile',
      ),
    ];

    if (isCompact) {
      return Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: screens,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          destinations: destinations,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            labelType: NavigationRailLabelType.all,
            onDestinationSelected: (index) =>
                setState(() => _selectedIndex = index),
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.hub_rounded,
                  color: AppColors.softOrange,
                  size: 24,
                ),
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.explore_outlined),
                selectedIcon: Icon(Icons.explore_rounded),
                label: Text('Explore'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.add_circle_outline_rounded),
                selectedIcon: Icon(Icons.add_circle_rounded),
                label: Text('Report'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: Text('Profile'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: IndexedStack(
              index: _selectedIndex,
              children: screens,
            ),
          ),
        ],
      ),
    );
  }
}
