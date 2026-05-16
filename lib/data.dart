import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class User {
  int? id;
  String name;
  String email;
  String password;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      password: map['password'],
    );
  }
}

class Entry {
  int? id;
  int userId;
  String title;
  String content;
  String mood;
  DateTime date;

  Entry({
    this.id,
    required this.userId,
    required this.title,
    required this.content,
    required this.mood,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'content': content,
      'mood': mood,
      'date': date.toIso8601String(),
    };
  }

  factory Entry.fromMap(Map<String, dynamic> map) {
    return Entry(
      id: map['id'],
      userId: map['userId'],
      title: map['title'],
      content: map['content'],
      mood: map['mood'],
      date: DateTime.parse(map['date']),
    );
  }
}

class MyTask {
  int? id;
  int entryId;
  String name;
  int isDone;

  MyTask({
    this.id,
    required this.entryId,
    required this.name,
    this.isDone = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'entryId': entryId,
      'name': name,
      'isDone': isDone,
    };
  }

  factory MyTask.fromMap(Map<String, dynamic> map) {
    return MyTask(
      id: map['id'],
      entryId: map['entryId'],
      name: map['name'],
      isDone: map['isDone'],
    );
  }
}

class AppData {
  static late Database _database;

  static Future<void> init() async {
    _database = await openDatabase(
      join(await getDatabasesPath(), 'journal_database.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            password TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE entries(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            userId INTEGER NOT NULL,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            mood TEXT NOT NULL,
            date TEXT NOT NULL,
            FOREIGN KEY(userId) REFERENCES users(id) ON DELETE CASCADE
          )
        ''');
        await db.execute('''
          CREATE TABLE tasks(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            entryId INTEGER NOT NULL,
            name TEXT NOT NULL,
            isDone INTEGER DEFAULT 0,
            FOREIGN KEY(entryId) REFERENCES entries(id) ON DELETE CASCADE
          )
        ''');
      },
    );
  }

  static Future<int> addUser(User user) async {
    return await _database.insert('users', user.toMap());
  }

  static Future<User?> login(String email, String password) async {
    final List<Map<String, dynamic>> maps = await _database.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    }
    return null;
  }

  static Future<List<User>> getAllUsers() async {
    final List<Map<String, dynamic>> maps = await _database.query('users');
    return List.generate(maps.length, (i) => User.fromMap(maps[i]));
  }

  static Future<int> addEntry(Entry entry) async {
    return await _database.insert('entries', entry.toMap());
  }

  static Future<void> updateEntry(Entry entry) async {
    await _database.update(
      'entries',
      entry.toMap(),
      where: 'id = ?',
      whereArgs: [entry.id],
    );
  }

  static Future<List<Entry>> getUserEntries(int userId) async {
    final List<Map<String, dynamic>> maps = await _database.query(
      'entries',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'date DESC',
    );
    return List.generate(maps.length, (i) => Entry.fromMap(maps[i]));
  }

  static Future<void> deleteEntry(int entryId) async {
    await _database.delete('entries', where: 'id = ?', whereArgs: [entryId]);
  }

  static Future<int> addTask(MyTask task) async {
    return await _database.insert('tasks', task.toMap());
  }

  static Future<List<MyTask>> getEntryTasks(int entryId) async {
    final List<Map<String, dynamic>> maps = await _database.query(
      'tasks',
      where: 'entryId = ?',
      whereArgs: [entryId],
    );
    return List.generate(maps.length, (i) => MyTask.fromMap(maps[i]));
  }

  static Future<void> updateTask(MyTask task) async {
    await _database.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  static Future<void> deleteTask(int taskId) async {
    await _database.delete('tasks', where: 'id = ?', whereArgs: [taskId]);
  }
}