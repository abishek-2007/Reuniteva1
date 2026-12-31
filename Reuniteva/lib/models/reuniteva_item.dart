enum ItemStatus {
  lost,
  found,
  reunited,
}

extension ItemStatusLabel on ItemStatus {
  String get label {
    switch (this) {
      case ItemStatus.lost:
        return 'Lost';
      case ItemStatus.found:
        return 'Found';
      case ItemStatus.reunited:
        return 'Reunited';
    }
  }
}

class ReunitevaItem {
  final String id;
  final String title;
  final String description;
  final String category;
  final String location;
  final String reportedBy;
  final String contactInfo;
  final DateTime dateReported;
  final ItemStatus status;

  const ReunitevaItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.location,
    required this.reportedBy,
    required this.contactInfo,
    required this.dateReported,
    required this.status,
  });

  ReunitevaItem copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? location,
    String? reportedBy,
    String? contactInfo,
    DateTime? dateReported,
    ItemStatus? status,
  }) {
    return ReunitevaItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      location: location ?? this.location,
      reportedBy: reportedBy ?? this.reportedBy,
      contactInfo: contactInfo ?? this.contactInfo,
      dateReported: dateReported ?? this.dateReported,
      status: status ?? this.status,
    );
  }
}
