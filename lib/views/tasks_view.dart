import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers.dart';
import '../data.dart';


class TasksView extends StatelessWidget {
  TasksView({super.key});

  final TaskController taskController = Get.put(TaskController());
  final taskNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final entryId = Get.arguments as int;
    taskController.loadTasks(entryId);

    return Scaffold(
      appBar: AppBar(
        title: Text('tasks'.tr),
      ),
      body: Obx(() {
        if (taskController.tasks.isEmpty) {
          return Center(
            child: Text(
              'no_tasks'.tr,
              style: const TextStyle(color: Color(0xFFD9A5A5), fontSize: 16),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: taskController.tasks.length,
          itemBuilder: (context, index) {
            final task = taskController.tasks[index];
            return Card(
              child: Dismissible(
                key: Key(task.id.toString()),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) => taskController.deleteTask(task),
                child: ListTile(
                  leading: Checkbox(
                    value: task.isDone == 1,
                    onChanged: (_) => taskController.toggleTask(task),
                    activeColor: const Color(0xFFFF8A8A),
                  ),
                  title: Text(
                    task.name,
                    style: TextStyle(
                      decoration: task.isDone == 1 ? TextDecoration.lineThrough : null,
                      color: task.isDone == 1 ? const Color(0xFFD9A5A5) : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit, color: Color(0xFFFF8A8A)),
                    onPressed: () => _showEditTaskDialog(task),
                  ),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showAddTaskDialog() {
    taskNameController.clear();
    Get.defaultDialog(
      title: 'add_task'.tr,
      content: TextField(
        controller: taskNameController,
        decoration: InputDecoration(
          hintText: 'task_name'.tr,
        ),
        autofocus: true,
      ),
      textConfirm: 'save'.tr,
      textCancel: 'back'.tr,
      confirmTextColor: Colors.white,
      buttonColor: const Color(0xFFFF8A8A),
      onConfirm: () {
        if (taskNameController.text.trim().isNotEmpty) {
          taskController.addTask(taskNameController.text.trim());
        }
      },
    );
  }

  void _showEditTaskDialog(MyTask task) {
    final editController = TextEditingController(text: task.name);
    Get.defaultDialog(
      title: 'تعديل المهمة',
      content: TextField(
        controller: editController,
        decoration: const InputDecoration(
          hintText: 'اسم المهمة',
        ),
        autofocus: true,
      ),
      textConfirm: 'حفظ',
      textCancel: 'إلغاء',
      confirmTextColor: Colors.white,
      buttonColor: const Color(0xFFFF8A8A),
      onConfirm: () {
        if (editController.text.trim().isNotEmpty) {
          taskController.updateTask(task, editController.text.trim());
        }
      },
    );
  }
}