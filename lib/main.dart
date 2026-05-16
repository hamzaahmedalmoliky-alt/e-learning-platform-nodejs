import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';
import 'controllers.dart';
import 'views/splash_view.dart';
import 'views/login_view.dart';
import 'views/register_view.dart';
import 'views/home_view.dart';
import 'views/add_entry_view.dart';
import 'views/entry_detail_view.dart';
import 'views/tasks_view.dart';
import 'views/settings_view.dart';
import 'views/edit_entry_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppData.init();
  final prefs = await SharedPreferences.getInstance();
  final isDarkMode = prefs.getBool('isDarkMode') ?? false;
  final languageCode = prefs.getString('languageCode') ?? 'ar';
  runApp(MyApp(isDarkMode: isDarkMode, languageCode: languageCode));
}

class MyApp extends StatelessWidget {
  final bool isDarkMode;
  final String languageCode;

  const MyApp(
      {super.key, required this.isDarkMode, required this.languageCode});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'مفكرتي',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      translations: AppTranslations(),
      locale: Locale(languageCode),
      fallbackLocale: const Locale('ar', 'SA'),
      debugShowCheckedModeBanner: false,
      getPages: [
        GetPage(name: '/', page: () => SplashView()),
        GetPage(name: '/login', page: () => LoginView()),
        GetPage(name: '/register', page: () => RegisterView()),
        GetPage(name: '/home', page: () => HomeView()),
        GetPage(name: '/add-entry', page: () => AddEntryView()),
        GetPage(name: '/entry-detail', page: () => EntryDetailView()),
        GetPage(name: '/edit-entry', page: () =>  EditEntryView()),
        GetPage(name: '/tasks', page: () => TasksView()),
        GetPage(name: '/settings', page: () => SettingsView()),
      ],
      initialRoute: '/',
    );
  }
}

class AppTheme {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.pink,
    scaffoldBackgroundColor: const Color(0xFFFEF5F5),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFFB7B2),
      centerTitle: true,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFF8A8A),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 14),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Color(0xFFFF8A8A), width: 1.5),
      ),
      hintStyle: const TextStyle(color: Color(0xFFD9A5A5)),
    ),
    cardTheme: CardTheme(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 3,
    ),
    iconTheme: const IconThemeData(color: Color(0xFFFF8A8A)),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFFFF8A8A),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF5C3A3A)),
      bodyMedium: TextStyle(color: Color(0xFF5C3A3A)),
      titleLarge: TextStyle(color: Color(0xFF5C3A3A)),
    ),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.pink,
    scaffoldBackgroundColor: const Color(0xFF2D1A2A),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF5C2A4A),
      centerTitle: true,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFD95B8A),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 14),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF3D2538),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Color(0xFFD95B8A), width: 1.5),
      ),
      hintStyle: const TextStyle(color: Color(0xFFB880A0)),
    ),
    cardTheme: CardTheme(
      color: const Color(0xFF3D2538),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 3,
    ),
    iconTheme: const IconThemeData(color: Color(0xFFD95B8A)),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFFD95B8A),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFF5E0F0)),
      bodyMedium: TextStyle(color: Color(0xFFE8C0E0)),
      titleLarge: TextStyle(color: Color(0xFFF5E0F0)),
    ),
  );
}

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'ar_SA': {
          'app_name': 'مفكرتي',
          'login': 'تسجيل الدخول',
          'register': 'إنشاء حساب',
          'email': 'البريد الإلكتروني',
          'password': 'كلمة المرور',
          'name': 'الاسم',
          'no_account': 'ليس لديك حساب؟',
          'have_account': 'لديك حساب بالفعل؟',
          'welcome_back': 'مرحباً بعودتك',
          'create_account': 'إنشاء حساب جديد',
          'my_journal': 'مذكراتي',
          'add_entry': 'إضافة مذكرة',
          'title': 'العنوان',
          'content': 'المحتوى',
          'mood': 'المزاج',
          'happy': 'سعيدة 😊',
          'sad': 'حزينة 😢',
          'excited': 'متحمسة 🤩',
          'calm': 'هادئة 😌',
          'tasks': 'المهام',
          'add_task': 'إضافة مهمة',
          'task_name': 'اسم المهمة',
          'mark_done': 'تم الإنجاز',
          'delete': 'حذف',
          'save': 'حفظ',
          'back': 'رجوع',
          'logout': 'تسجيل خروج',
          'no_entries': 'لا توجد مذكرات بعد، أضيفي أول مذكرة لك',
          'no_tasks': 'لا توجد مهام لهذه المذكرة',
          'settings': 'الإعدادات',
          'theme': 'المظهر',
          'light_mode': 'وضع فاتح',
          'dark_mode': 'وضع داكن',
          'language': 'اللغة',
          'arabic': 'العربية',
          'english': 'English',
          'change_language': 'تغيير اللغة',
          'change_theme': 'تغيير المظهر',
        },
        'en_US': {
          'app_name': 'My Journal',
          'login': 'Login',
          'register': 'Sign Up',
          'email': 'Email',
          'password': 'Password',
          'name': 'Name',
          'no_account': "Don't have an account?",
          'have_account': 'Already have an account?',
          'welcome_back': 'Welcome Back',
          'create_account': 'Create New Account',
          'my_journal': 'My Journal',
          'add_entry': 'Add Entry',
          'title': 'Title',
          'content': 'Content',
          'mood': 'Mood',
          'happy': 'Happy 😊',
          'sad': 'Sad 😢',
          'excited': 'Excited 🤩',
          'calm': 'Calm 😌',
          'tasks': 'Tasks',
          'add_task': 'Add Task',
          'task_name': 'Task Name',
          'mark_done': 'Mark Done',
          'delete': 'Delete',
          'save': 'Save',
          'back': 'Back',
          'logout': 'Logout',
          'no_entries': 'No entries yet, add your first one',
          'no_tasks': 'No tasks for this entry',
          'settings': 'Settings',
          'theme': 'Theme',
          'light_mode': 'Light Mode',
          'dark_mode': 'Dark Mode',
          'language': 'Language',
          'arabic': 'العربية',
          'english': 'English',
          'change_language': 'Change Language',
          'change_theme': 'Change Theme',
        },
      };
}
