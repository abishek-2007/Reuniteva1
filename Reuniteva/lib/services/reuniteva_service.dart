import '../models/app_user.dart';
import '../models/reuniteva_item.dart';

class ReunitevaService {
  static final ReunitevaService instance = ReunitevaService._internal();

  ReunitevaService._internal();

  final List<ReunitevaItem> _items = [
    ReunitevaItem(
      id: 'REV-101',
      title: 'Black Leather Wallet',
      description: 'Contains a student ID card and metro pass. Slightly worn edges.',
      category: 'Personal Items',
      location: 'Central Bus Terminal, Platform 4',
      reportedBy: 'Ananya Nair',
      contactInfo: 'ananya.n@example.com',
      dateReported: DateTime(2026, 12, 29),
      status: ItemStatus.lost,
    ),
    ReunitevaItem(
      id: 'REV-102',
      title: 'Silver Keychain with 3 Keys',
      description: 'Found near the library entrance bench with a blue silicone tag.',
      category: 'Keys',
      location: 'City Central Library',
      reportedBy: 'Karthik Raj',
      contactInfo: 'karthik.r@example.com',
      dateReported: DateTime(2026, 12, 30),
      status: ItemStatus.found,
    ),
    ReunitevaItem(
      id: 'REV-103',
      title: 'Wireless Earbuds Case',
      description: 'White charging case with a small scratch on the back hinge.',
      category: 'Electronics',
      location: 'University Cafeteria',
      reportedBy: 'Meera Menon',
      contactInfo: 'meera.m@example.com',
      dateReported: DateTime(2026, 12, 28),
      status: ItemStatus.reunited,
    ),
    ReunitevaItem(
      id: 'REV-104',
      title: 'Navy Blue Backpack',
      description: 'Canvas backpack holding notebooks and a stainless steel bottle.',
      category: 'Bags',
      location: 'Metro Station Exit B',
      reportedBy: 'Vikram Dev',
      contactInfo: 'vikram.d@example.com',
      dateReported: DateTime(2026, 12, 31),
      status: ItemStatus.lost,
    ),
    ReunitevaItem(
      id: 'REV-105',
      title: 'Tortoiseshell Reading Glasses',
      description: 'Left inside a dark green hard case at the park pavilion.',
      category: 'Accessories',
      location: 'Riverside Park',
      reportedBy: 'Priya Sharma',
      contactInfo: 'priya.s@example.com',
      dateReported: DateTime(2026, 12, 30),
      status: ItemStatus.found,
    ),
  ];

  List<ReunitevaItem> get allItems => List.unmodifiable(_items);

  AppUser get currentUser => AppUser(
        name: 'Abishek',
        email: 'abishek@reuniteva.app',
        location: 'Coimbatore, IN',
        reportsSubmitted: _items.length,
        itemsReunited:
            _items.where((item) => item.status == ItemStatus.reunited).length,
      );

  List<ReunitevaItem> filterItems({
    String query = '',
    ItemStatus? status,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return _items.where((item) {
      final matchesStatus = status == null || item.status == status;
      final matchesQuery = normalizedQuery.isEmpty ||
          item.title.toLowerCase().contains(normalizedQuery) ||
          item.location.toLowerCase().contains(normalizedQuery) ||
          item.category.toLowerCase().contains(normalizedQuery) ||
          item.description.toLowerCase().contains(normalizedQuery);
      return matchesStatus && matchesQuery;
    }).toList();
  }

  ReunitevaItem addItem({
    required String title,
    required String description,
    required String category,
    required String location,
    required String contactInfo,
    required ItemStatus status,
  }) {
    final nextNumber = 101 + _items.length;
    final newItem = ReunitevaItem(
      id: 'REV-$nextNumber',
      title: title.trim(),
      description: description.trim(),
      category: category,
      location: location.trim(),
      reportedBy: currentUser.name,
      contactInfo: contactInfo.trim(),
      dateReported: DateTime.now(),
      status: status,
    );
    _items.insert(0, newItem);
    return newItem;
  }

  void markReunited(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) return;
    _items[index] = _items[index].copyWith(status: ItemStatus.reunited);
  }

  int countByStatus(ItemStatus status) {
    return _items.where((item) => item.status == status).length;
  }
}
