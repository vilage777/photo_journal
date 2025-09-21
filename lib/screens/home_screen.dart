import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:photo_journal/providers/auth_provider.dart';
import 'package:photo_journal/services/journal_service.dart';
import 'package:photo_journal/models/journal_entry.dart';
import 'package:photo_journal/screens/add_entry_screen.dart';
import 'package:photo_journal/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final JournalService _journalService = JournalService();
  List<JournalEntry> _entries = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    setState(() => _isLoading = true);
    try {
      final auth = Provider.of<AuthProvider>(context, listen: false);
      _entries = await _journalService.getJournalEntries(auth.user!.id);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка загрузки: $e')),
      );
    }
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Фото Журнал'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => auth.signOut(),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _entries.isEmpty
              ? const Center(child: Text('Нет записей. Добавьте первую!'))
              : ListView.builder(
                  itemCount: _entries.length,
                  itemBuilder: (context, index) {
                    final entry = _entries[index];
                    return Card(
                      margin: const EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: entry.photoUrl != null
                            ? Image.network(entry.photoUrl!, width: 50, height: 50, fit: BoxFit.cover)
                            : const Icon(Icons.photo, size: 50),
                        title: Text(entry.title),
                        subtitle: Text(entry.createdAt.toString().split(' ')[0]),
                        onTap: () {
                          // TODO: Navigate to entry detail
                        },
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddEntryScreen()),
          );
          _loadEntries(); // Refresh after adding
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}