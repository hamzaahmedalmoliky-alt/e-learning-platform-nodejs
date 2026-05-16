import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final AuthController authController = Get.find();
  final JournalController journalController = Get.put(JournalController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('my_journal'.tr),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Get.toNamed('/settings'),
          ),
          IconButton(
            onPressed: () => authController.logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Obx(() {
        if (journalController.entries.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.auto_awesome,
                  size: 70,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFFD95B8A)
                      : const Color(0xFFFFB7B2),
                ),
                const SizedBox(height: 20),
                Text(
                  'no_entries'.tr,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color(0xFFD9A5A5),
                  ),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 10),
          itemCount: journalController.entries.length,
          itemBuilder: (context, index) {
            final entry = journalController.entries[index];
            return Card(
              child: ListTile(
                onTap: () => Get.toNamed('/entry-detail', arguments: entry),
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFFFB7B2),
                  child: _getMoodIcon(entry.mood),
                ),
                title: Text(
                  entry.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  entry.content.length > 50 
                      ? '${entry.content.substring(0, 50)}...' 
                      : entry.content,
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Color(0xFFFF8A8A)),
                  onPressed: () => journalController.deleteEntry(entry),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed('/add-entry'),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _getMoodIcon(String mood) {
    switch (mood) {
      case 'happy':
        return const Text('😊', style: TextStyle(fontSize: 20));
      case 'sad':
        return const Text('😢', style: TextStyle(fontSize: 20));
      case 'excited':
        return const Text('🤩', style: TextStyle(fontSize: 20));
      default:
        return const Text('😌', style: TextStyle(fontSize: 20));
    }
  }
}