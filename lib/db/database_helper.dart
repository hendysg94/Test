import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

class DatabaseHelper {
  static Database? _db;

  static Future<Database> get db async {
    _db ??= await _initDb();
    return _db!;
  }

  static Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'app.db');
    return openDatabase(path, version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT UNIQUE NOT NULL,
            password TEXT NOT NULL
          )
        ''');
      },
      onOpen: (db) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT UNIQUE NOT NULL,
            password TEXT NOT NULL
          )
        ''');
      },
    );
  }

  static String _hash(String password) =>
      sha256.convert(utf8.encode(password)).toString();

  static Future<String?> register(String username, String password) async {
    try {
      await (await db).insert('users', {
        'username': username,
        'password': _hash(password),
      });
      return null; // sukses
    } catch (e) {
      final msg = e.toString();
      if (msg.contains('UNIQUE')) return 'Username sudah digunakan';
      return 'Error: $msg';
    }
  }

  static Future<bool> login(String username, String password) async {
    final result = await (await db).query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, _hash(password)],
    );
    return result.isNotEmpty;
  }
}
