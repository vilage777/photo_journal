import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://zfsbvebvakwgsgjkkxho.supabase.co'; // Replace with your Supabase project URL
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inpmc2J2ZWJ2YWt3Z3NnamtreGhvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgwMzUzOTgsImV4cCI6MjA3MzYxMTM5OH0.pEUG6deCxT0hMgNqRXlgGfGh-0h4UvJZnbWJjhYucb8'; // Replace with your Supabase anon key

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}