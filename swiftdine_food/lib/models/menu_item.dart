class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String image; // Using imageUrl as it's more descriptive
  final String category;
  final bool isAvailable;
  final int preparationTime;
  final List<String> ingredients;
  final double rating;
  final int reviews;
  final List<String> allergens;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.image,
    required this.isAvailable,
    required this.preparationTime,
    this.ingredients = const [],
    this.rating = 0.0,
    this.reviews = 0,
    this.allergens = const [],
  });

  // Optional: Create a factory constructor to handle migration from the old format
  factory MenuItem.fromLegacy({
    required String id,
    required String name,
    required String description,
    required double price,
    required String image, // Old field name
    required String category,
    required bool isAvailable,
    required int preparationTime,
    List<String>? ingredients,
  }) {
    return MenuItem(
      id: id,
      name: name,
      description: description,
      price: price,
      imageUrl: image, // Map old 'image' to new 'imageUrl'
      category: category,
      isAvailable: isAvailable,
      preparationTime: preparationTime,
      ingredients: ingredients ?? const [],
      image: '',
      // rating and reviews default to 0
      // allergens defaults to empty list
    );
  }

  // Optional: Add a copyWith method for easy updates
  MenuItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
    bool? isAvailable,
    int? preparationTime,
    List<String>? ingredients,
    double? rating,
    int? reviews,
    List<String>? allergens,
  }) {
    return MenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      isAvailable: isAvailable ?? this.isAvailable,
      preparationTime: preparationTime ?? this.preparationTime,
      ingredients: ingredients ?? this.ingredients,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      allergens: allergens ?? this.allergens,
      image: '',
    );
  }
}
