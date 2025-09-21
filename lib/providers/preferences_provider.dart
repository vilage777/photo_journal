import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:photo_journal/models/user_preferences.dart';

class PreferencesProvider with ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;
  UserPreferences? _preferences;
  bool _isLoading = false;

  UserPreferences? get preferences => _preferences;
  bool get isLoading => _isLoading;

  Future<void> loadPreferences(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _supabase
          .from('user_preferences')
          .select()
          .eq('user_id', userId)
          .single();

      _preferences = UserPreferences.fromJson(response);
    } catch (e) {
      // If no preferences exist, create default
      _preferences = UserPreferences(
        userId: userId,
        theme: 'light',
        notifications: true,
        language: 'ru',
      );
      await savePreferences();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> savePreferences() async {
    if (_preferences == null) return;

    try {
      await _supabase.from('user_preferences').upsert(_preferences!.toJson());
      notifyListeners();
    } catch (e) {
      throw Exception('Ошибка сохранения настроек: $e');
    }
  }

  void updateTheme(String theme) {
    if (_preferences != null) {
      _preferences = UserPreferences(
        userId: _preferences!.userId,
        theme: theme,
        notifications: _preferences!.notifications,
        language: _preferences!.language,
      );
      savePreferences();
    }
  }

  void updateNotifications(bool notifications) {
    if (_preferences != null) {
      _preferences = UserPreferences(
        userId: _preferences!.userId,
        theme: _preferences!.theme,
        notifications: notifications,
        language: _preferences!.language,
      );
      savePreferences();
    }
  }

  void updateLanguage(String language) {
    if (_preferences != null) {
      _preferences = UserPreferences(
        userId: _preferences!.userId,
        theme: _preferences!.theme,
        notifications: _preferences!.notifications,
        language: language,
      );
      savePreferences();
    }
  }
}