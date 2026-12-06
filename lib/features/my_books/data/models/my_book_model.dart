class MyBookModel {
  final String userBookId;
  final String bookId;
  final String title;
  final String author;
  final String? coverUrl;
  final double? price;
  final String? listingType;

  final String? categoryId;
  final String? publisher;
  final String? edition;
  final String? description;
  final DateTime? createdAt;

  const MyBookModel({
    required this.userBookId,
    required this.bookId,
    required this.title,
    required this.author,
    this.categoryId,
    this.publisher,
    this.edition,
    this.description,
    this.createdAt,
    this.coverUrl,
    this.price,
    this.listingType,
  });

  factory MyBookModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic>? book =
    json['books'] as Map<String, dynamic>?;

    if (book == null) {
      throw const FormatException(
        "Related book details are missing.",
      );
    }

    final String? createdAtValue =
    json['created_at'] as String?;

    final List<dynamic> listingRows =
        json['listings'] as List<dynamic>? ?? <dynamic>[];

    final Map<String, dynamic>? listing = listingRows.isEmpty
        ? null
        : listingRows.first as Map<String, dynamic>;

    return MyBookModel(
      userBookId: json['id'] as String,
      bookId: book['id'] as String,
      title: book['title'] as String,
      author: book['author'] as String,
      categoryId: book['category_id'] as String?,
      publisher: book['publisher'] as String?,
      edition: book['edition'] as String?,
      description: book['description'] as String?,
      createdAt: createdAtValue == null
          ? null
          : DateTime.parse(createdAtValue),
      coverUrl: json['cover_signed_url'] as String?,
      price: (listing?['price'] as num?)?.toDouble(),
      listingType: listing?['listing_type'] as String?,
    );
  }
}
