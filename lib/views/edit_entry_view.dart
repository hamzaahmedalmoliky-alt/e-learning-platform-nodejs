import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data.dart';
import '../controllers.dart';

class EditEntryView extends StatelessWidget {
  EditEntryView({super.key});

  final Entry entry = Get.arguments;
  final JournalController journalController = Get.find();
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final selectedMood = ''.obs;

  final moods = [
    {'value': 'happy', 'icon': '😊', 'label': 'happy'},
    {'value': 'sad', 'icon': '😢', 'label': 'sad'},
    {'value': 'excited', 'icon': '🤩', 'label': 'excited'},
    {'value': 'calm', 'icon': '😌', 'label': 'calm'},
  ];

  @override
  void initState() {
    titleController.text = entry.title;
    contentController.text = entry.content;
    selectedMood.value = entry.mood;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تعديل المذكرة'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: 'title'.tr,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: contentController,
              decoration: InputDecoration(
                hintText: 'content'.tr,
              ),
              maxLines: 8,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Text(
                  '${'mood'.tr}: ',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(width: 10),
                ...moods.map((mood) => Obx(() => GestureDetector(
                  onTap: () => selectedMood.value = mood['value']!,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: selectedMood.value == mood['value']
                          ? const Color(0xFFFFB7B2)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: const Color(0xFFFFB7B2),
                      ),
                    ),
                    child: Text(
                      mood['icon']!,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ))),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                journalController.updateEntry(
                  entry,
                  titleController.text,
                  contentController.text,
                  selectedMood.value,
                );
              },
              child: Text('حفظ التعديلات'),
            ),
          ],
        ),
      ),
    );
  }
}