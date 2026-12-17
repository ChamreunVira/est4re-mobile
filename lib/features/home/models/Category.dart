class Category {
  final int id;
  final String name;
  final String description;
  final DateTime created_at;
  final DateTime updated_at;

  Category({
    required this.id,
    required this.name,
    required this.description,
    required this.created_at,
    required this.updated_at,
  });

  static List<Category> getCategories() {
    return List.of([
      Category(
        id: 1,
        name: 'Computer',
        description: 'Good',
        created_at: DateTime.now(),
        updated_at: DateTime.now(),
      ),

      Category(
        id: 2,
        name: 'IoT',
        description: 'STEM items components.',
        created_at: DateTime.now(),
        updated_at: DateTime.now(),
      ),

      Category(
        id: 3,
        name: 'Keyboard',
        description: 'Best keyboard balance coding daily day.',
        created_at: DateTime.now(),
        updated_at: DateTime.now(),
      ),
      Category(
        id: 4,
        name: 'Phone',
        description: 'Popular phone 2026.',
        created_at: DateTime.now(),
        updated_at: DateTime.now(),
      ),
    ]);
  }
}
