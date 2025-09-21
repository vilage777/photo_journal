class UserPreferences {
  final String userId;
  final String theme;
  final bool notifications;
  final String language;

  UserPreferences({
    required this.userId,
    required this.theme,
    required this.notifications,
    required this.language,
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      userId: json['user_id'],
      theme: json['theme'] ?? 'light',
      notifications: json['notifications'] ?? true,
      language: json['language'] ?? 'ru',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'theme': theme,
      'notifications': notifications,
      'language': language,
    };
  }
}