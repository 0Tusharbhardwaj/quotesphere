class Quote {
  final String id;
  final String text;
  final String author;
  final String category;
  final String mood;

  Quote({
    required this.id,
    required this.text,
    required this.author,
    required this.category,
    required this.mood,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      id: json['id'],
      text: json['text'],
      author: json['author'],
      category: json['category'],
      mood: json['mood'] ?? 'Motivated',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'author': author,
      'category': category,
      'mood': mood,
    };
  }
}
