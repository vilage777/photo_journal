class JournalEntry {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final String? photoUrl;
  final String? analysis;
  final DateTime createdAt;

  JournalEntry({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    this.photoUrl,
    this.analysis,
    required this.createdAt,
  });

  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    return JournalEntry(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'],
      description: json['description'],
      photoUrl: json['photo_url'],
      analysis: json['analysis'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'title': title,
      'description': description,
      'photo_url': photoUrl,
      'analysis': analysis,
      'created_at': createdAt.toIso8601String(),
    };
  }
}