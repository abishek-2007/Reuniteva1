class AppUser {
  final String name;
  final String email;
  final String location;
  final int reportsSubmitted;
  final int itemsReunited;

  const AppUser({
    required this.name,
    required this.email,
    required this.location,
    required this.reportsSubmitted,
    required this.itemsReunited,
  });
}
