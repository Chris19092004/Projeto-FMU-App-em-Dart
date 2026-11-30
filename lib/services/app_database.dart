import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Local SQLite database: users, lesson progress and the saved session.
class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();

  Database? _db;

  Future<Database> get db async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'devschool.db');
    return openDatabase(
      path,
      version: 1,
      onConfigure: (d) => d.execute('PRAGMA foreign_keys = ON'),
      onCreate: (d, version) async {
        await d.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            password_hash TEXT NOT NULL,
            salt TEXT NOT NULL,
            created_at TEXT NOT NULL
          )''');
        await d.execute('''
          CREATE TABLE progress (
            user_id INTEGER NOT NULL,
            course_id TEXT NOT NULL,
            lesson_index INTEGER NOT NULL,
            PRIMARY KEY (user_id, course_id, lesson_index),
            FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
          )''');
        await d.execute(
            'CREATE TABLE settings (name TEXT PRIMARY KEY, value TEXT NOT NULL)');
      },
    );
  }

  // ---- users

  Future<int> insertUser(String name, String email, String hash, String salt) async {
    return (await db).insert('users', {
      'name': name,
      'email': email,
      'password_hash': hash,
      'salt': salt,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<Map<String, Object?>?> userByEmail(String email) async {
    final rows = await (await db)
        .query('users', where: 'email = ?', whereArgs: [email], limit: 1);
    return rows.isEmpty ? null : rows.first;
  }

  Future<Map<String, Object?>?> userById(int id) async {
    final rows = await (await db)
        .query('users', where: 'id = ?', whereArgs: [id], limit: 1);
    return rows.isEmpty ? null : rows.first;
  }

  // ---- progress

  Future<Set<String>> loadProgress(int userId) async {
    final rows = await (await db)
        .query('progress', where: 'user_id = ?', whereArgs: [userId]);
    return {for (final r in rows) '${r['course_id']}:${r['lesson_index']}'};
  }

  Future<void> setLesson(int userId, String courseId, int index, bool done) async {
    final d = await db;
    if (done) {
      await d.insert(
        'progress',
        {'user_id': userId, 'course_id': courseId, 'lesson_index': index},
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    } else {
      await d.delete(
        'progress',
        where: 'user_id = ? AND course_id = ? AND lesson_index = ?',
        whereArgs: [userId, courseId, index],
      );
    }
  }

  // ---- session

  Future<String?> getSetting(String name) async {
    final rows = await (await db)
        .query('settings', where: 'name = ?', whereArgs: [name], limit: 1);
    return rows.isEmpty ? null : rows.first['value'] as String;
  }

  Future<void> setSetting(String name, String value) async {
    await (await db).insert('settings', {'name': name, 'value': value},
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteSetting(String name) async {
    await (await db).delete('settings', where: 'name = ?', whereArgs: [name]);
  }
}
