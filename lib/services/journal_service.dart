import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:photo_journal/models/journal_entry.dart';

class JournalService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<JournalEntry>> getJournalEntries(String userId) async {
    final response = await _supabase
        .from('journal_entries')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return response.map<JournalEntry>((json) => JournalEntry.fromJson(json)).toList();
  }

  Future<JournalEntry> createJournalEntry(JournalEntry entry) async {
    final response = await _supabase
        .from('journal_entries')
        .insert(entry.toJson())
        .select()
        .single();

    return JournalEntry.fromJson(response);
  }

  Future<JournalEntry> updateJournalEntry(JournalEntry entry) async {
    final response = await _supabase
        .from('journal_entries')
        .update(entry.toJson())
        .eq('id', entry.id)
        .eq('user_id', entry.userId)
        .select()
        .single();

    return JournalEntry.fromJson(response);
  }

  Future<void> deleteJournalEntry(String id, String userId) async {
    await _supabase
        .from('journal_entries')
        .delete()
        .eq('id', id)
        .eq('user_id', userId);
  }

  Future<String?> analyzePhoto(String photoUrl) async {
    try {
      final response = await _supabase.functions.invoke(
        'analyze_photo',
        body: {'photoUrl': photoUrl},
      );

      if (response.status == 200 && response.data != null) {
        return response.data['analysis'];
      } else {
        throw Exception('Ошибка анализа фото');
      }
    } catch (e) {
      throw Exception('Ошибка вызова функции анализа: $e');
    }
  }
}