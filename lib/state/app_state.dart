import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:projeto/models/course.dart';
import 'package:projeto/services/app_database.dart';

class AppUser {
  final int id;
  final String name;
  final String email;
  const AppUser({required this.id, required this.name, required this.email});
}

/// Login session + lesson progress, both stored in SQLite.
class AppState extends ChangeNotifier {
  final AppDatabase _db = AppDatabase.instance;
  final Random _random = Random.secure();

  AppUser? user;
  Set<String> _done = {};

  /// Restores the saved session, if there is one.
  Future<void> init() async {
    final id = int.tryParse(await _db.getSetting('session_user_id') ?? '');
    if (id != null) {
      final row = await _db.userById(id);
      if (row != null) await _enter(row);
    }
  }

  Future<void> _enter(Map<String, Object?> row) async {
    final u = AppUser(
      id: row['id'] as int,
      name: row['name'] as String,
      email: row['email'] as String,
    );
    _done = await _db.loadProgress(u.id);
    await _db.setSetting('session_user_id', '${u.id}');
    user = u;
  }

  /// Each of these returns null on success, or an error message to show.
  Future<String?> register(String name, String email, String password) async {
    final mail = email.trim().toLowerCase();
    if (await _db.userByEmail(mail) != null) {
      return 'Este e-mail já está cadastrado.';
    }
    final salt = _newSalt();
    final id = await _db.insertUser(name.trim(), mail, _hash(password, salt), salt);
    await _enter((await _db.userById(id))!);
    notifyListeners();
    return null;
  }

  Future<String?> login(String email, String password) async {
    final row = await _db.userByEmail(email.trim().toLowerCase());
    if (row == null ||
        _hash(password, row['salt'] as String) != row['password_hash']) {
      return 'E-mail ou senha incorretos.';
    }
    await _enter(row);
    notifyListeners();
    return null;
  }

  Future<void> logout() async {
    await _db.deleteSetting('session_user_id');
    user = null;
    _done = {};
    notifyListeners();
  }

  // ---- password hashing (salted, 10,000 rounds of SHA-256)

  String _newSalt() =>
      base64Url.encode(List<int>.generate(16, (_) => _random.nextInt(256)));

  String _hash(String password, String salt) {
    List<int> bytes = utf8.encode('$salt$password');
    for (var i = 0; i < 10000; i++) {
      bytes = sha256.convert(bytes).bytes;
    }
    return base64Encode(bytes);
  }

  // ---- progress

  bool isDone(String courseId, int index) => _done.contains('$courseId:$index');

  int doneCount(Course course) => [
        for (var i = 0; i < course.lessons.length; i++)
          if (isDone(course.id, i)) i
      ].length;

  Future<void> setDone(String courseId, int index, bool done) async {
    final u = user;
    if (u == null) return;
    final key = '$courseId:$index';
    final changed = done ? _done.add(key) : _done.remove(key);
    if (!changed) return;
    notifyListeners();
    await _db.setLesson(u.id, courseId, index, done);
  }

  void markDone(String courseId, int index) => setDone(courseId, index, true);

  void toggle(String courseId, int index) =>
      setDone(courseId, index, !isDone(courseId, index));
}

/// Gives every screen access to the AppState.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({
    super.key,
    required AppState super.notifier,
    required super.child,
  });

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
