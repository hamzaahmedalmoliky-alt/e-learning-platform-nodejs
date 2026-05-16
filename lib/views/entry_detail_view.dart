import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data.dart';
import '../controllers.dart';

class EntryDetailView extends StatelessWidget {
  EntryDetailView({super.key});

  final Entry entry = Get.arguments;
  final JournalController journalController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(entry.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Get.toNamed('/edit-entry', arguments: entry),
          ),
          IconButton(
            icon: const Icon(Icons.task_outlined),
            onPressed: () => Get.toNamed('/tasks', arguments: entry.id),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFB7B2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: _getMoodIcon(entry.mood),
                ),
                const SizedBox(width: 15),
                Text(
                  _formatDate(entry.date),
                  style: const TextStyle(color: Color(0xFFD9A5A5)),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              entry.content,
              style: const TextStyle(fontSize: 16, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getMoodIcon(String mood) {
    switch (mood) {
      case 'happy':
        return const Text('😊', style: TextStyle(fontSize: 30));
      case 'sad':
        return const Text('😢', style: TextStyle(fontSize: 30));
      case 'excited':
        return const Text('🤩', style: TextStyle(fontSize: 30));
      default:
        return const Text('😌', style: TextStyle(fontSize: 30));
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}