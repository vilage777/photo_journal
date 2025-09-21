import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:photo_journal/providers/auth_provider.dart';
import 'package:photo_journal/services/journal_service.dart';
import 'package:photo_journal/services/photo_service.dart';
import 'package:photo_journal/services/storage_service.dart';
import 'package:photo_journal/models/journal_entry.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  File? _selectedImage;
  String? _analysis;
  bool _isLoading = false;

  final PhotoService _photoService = PhotoService();
  final StorageService _storageService = StorageService();
  final JournalService _journalService = JournalService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Новая запись')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Заголовок'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Описание'),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              _selectedImage != null
                  ? Image.file(_selectedImage!, height: 200, fit: BoxFit.cover)
                  : const Text('Фото не выбрано'),
              const SizedBox(height: 16),
              Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: _pickImage,
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Галерея'),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    onPressed: _takePhoto,
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Камера'),
                  ),
                ],
              ),
              if (_analysis != null) ...[
                const SizedBox(height: 16),
                const Text('AI анализ:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(_analysis!),
              ],
              const SizedBox(height: 20),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _saveEntry,
                      child: const Text('Сохранить'),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    final image = await _photoService.pickImageFromGallery();
    if (image != null) {
      setState(() => _selectedImage = image);
      await _analyzeImage();
    }
  }

  Future<void> _takePhoto() async {
    final image = await _photoService.takePhoto();
    if (image != null) {
      setState(() => _selectedImage = image);
      await _analyzeImage();
    }
  }

  Future<void> _analyzeImage() async {
    if (_selectedImage == null) return;
    setState(() => _isLoading = true);
    try {
      // First upload to get URL
      final userId = Provider.of<AuthProvider>(context, listen: false).user!.id;
      final photoUrl = await _storageService.uploadPhoto(_selectedImage!, userId);
      if (photoUrl != null) {
        _analysis = await _journalService.analyzePhoto(photoUrl);
        setState(() {});
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка анализа: $e')),
      );
    }
    setState(() => _isLoading = false);
  }

  Future<void> _saveEntry() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Введите заголовок')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final userId = Provider.of<AuthProvider>(context, listen: false).user!.id;
      String? photoUrl;

      if (_selectedImage != null) {
        photoUrl = await _storageService.uploadPhoto(_selectedImage!, userId);
      }

      final entry = JournalEntry(
        id: '', // Will be generated
        userId: userId,
        title: _titleController.text,
        description: _descriptionController.text,
        photoUrl: photoUrl,
        analysis: _analysis,
        createdAt: DateTime.now(),
      );

      await _journalService.createJournalEntry(entry);
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка сохранения: $e')),
      );
    }
    setState(() => _isLoading = false);
  }
}