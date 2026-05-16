import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';

class AuthController extends GetxController {
  var currentUser = Rx<User?>(null);
  var isLoading = false.obs;

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    final user = await AppData.login(email, password);
    if (user != null) {
      currentUser.value = user;
      Get.offAllNamed('/home');
      Get.snackbar(
        'مرحباً',
        'أهلاً بك ${user.name}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF8A8A),
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        'خطأ',
        'البريد الإلكتروني أو كلمة المرور غير صحيحة',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF8A8A),
        colorText: Colors.white,
      );
    }
    isLoading.value = false;
  }

  Future<void> register(String name, String email, String password) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    final newUser = User(name: name, email: email, password: password);
    await AppData.addUser(newUser);
    Get.back();
    Get.snackbar(
      'تم التسجيل',
      'يمكنك الآن تسجيل الدخول',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFFF8A8A),
      colorText: Colors.white,
    );
    isLoading.value = false;
  }

  void logout() {
    currentUser.value = null;
    Get.offAllNamed('/login');
  }
}

class JournalController extends GetxController {
  var entries = <Entry>[].obs;
  late AuthController authController;

  @override
  void onInit() {
    super.onInit();
    authController = Get.find();
    loadEntries();
  }

  void loadEntries() async {
    if (authController.currentUser.value != null && authController.currentUser.value!.id != null) {
      final List<Entry> loadedEntries = await AppData.getUserEntries(
        authController.currentUser.value!.id!,
      );
      entries.value = loadedEntries;
    }
  }

  Future<void> addEntry(String title, String content, String mood) async {
    if (title.trim().isEmpty || content.trim().isEmpty) {
      Get.snackbar('تنبيه', 'الرجاء إدخال العنوان والمحتوى');
      return;
    }
    final newEntry = Entry(
      userId: authController.currentUser.value!.id!,
      title: title.trim(),
      content: content.trim(),
      mood: mood,
      date: DateTime.now(),
    );
    await AppData.addEntry(newEntry);
    loadEntries();
    Get.back();
    Get.snackbar('تم', 'تم إضافة المذكرة بنجاح');
  }

  Future<void> updateEntry(Entry entry, String title, String content, String mood) async {
    if (title.trim().isEmpty || content.trim().isEmpty) {
      Get.snackbar('تنبيه', 'الرجاء إدخال العنوان والمحتوى');
      return;
    }
    final updatedEntry = Entry(
      id: entry.id,
      userId: entry.userId,
      title: title.trim(),
      content: content.trim(),
      mood: mood,
      date: entry.date,
    );
    await AppData.updateEntry(updatedEntry);
    loadEntries();
    Get.back();
    Get.snackbar('تم', 'تم تعديل المذكرة بنجاح');
  }

  void deleteEntry(Entry entry) async {
    await AppData.deleteEntry(entry.id!);
    loadEntries();
    Get.snackbar('تم', 'تم حذف المذكرة');
  }
}

class TaskController extends GetxController {
  var tasks = <MyTask>[].obs;
  late int currentEntryId;

  void loadTasks(int entryId) {
    currentEntryId = entryId;
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final List<MyTask> loadedTasks = await AppData.getEntryTasks(currentEntryId);
    tasks.value = loadedTasks;
  }

  Future<void> addTask(String name) async {
    if (name.trim().isEmpty) return;
    final newTask = MyTask(entryId: currentEntryId, name: name.trim());
    await AppData.addTask(newTask);
    _loadTasks();
    Get.back();
    Get.snackbar('تم', 'تم إضافة المهمة');
  }

  Future<void> updateTask(MyTask task, String newName) async {
    if (newName.trim().isEmpty) return;
    final updatedTask = MyTask(
      id: task.id,
      entryId: task.entryId,
      name: newName.trim(),
      isDone: task.isDone,
    );
    await AppData.updateTask(updatedTask);
    _loadTasks();
    Get.back();
    Get.snackbar('تم', 'تم تعديل المهمة');
  }

  Future<void> toggleTask(MyTask task) async {
    task.isDone = task.isDone == 0 ? 1 : 0;
    await AppData.updateTask(task);
    _loadTasks();
  }

  void deleteTask(MyTask task) async {
    await AppData.deleteTask(task.id!);
    _loadTasks();
    Get.snackbar('تم', 'تم حذف المهمة');
  }
}

class SettingsController extends GetxController {
  var isDarkMode = false.obs;
  var currentLanguage = 'ar'.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  void loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = prefs.getBool('isDarkMode') ?? false;
    currentLanguage.value = prefs.getString('languageCode') ?? 'ar';
  }

  Future<void> toggleTheme(bool value) async {
    isDarkMode.value = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> changeLanguage(String languageCode) async {
    currentLanguage.value = languageCode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('languageCode', languageCode);
    Get.updateLocale(Locale(languageCode));
    Get.snackbar(
      languageCode == 'ar' ? 'تم التغيير' : 'Changed',
      languageCode == 'ar' ? 'تم تغيير اللغة إلى العربية' : 'Language changed to English',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}