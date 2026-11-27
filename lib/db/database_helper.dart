import 'dart:convert';
import 'package:flutter/foundation.dart'; // Import for kIsWeb
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/category.dart';
import '../models/question.dart';
import '../data/initial_quiz_data.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('quiz_master.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    String path;
    if (kIsWeb) {
      path = filePath; // Web uses simple path
    } else {
      final dbPath = await getDatabasesPath();
      path = join(dbPath, filePath);
    }

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute('DROP TABLE IF EXISTS questions');
        await db.execute('DROP TABLE IF EXISTS categories'); // Drop child first if FK exists, but here structure is simple
        await db.execute('DROP TABLE IF EXISTS results');
        await _createDB(db, newVersion);
      },
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE categories (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      iconCode TEXT NOT NULL,
      parentId INTEGER
    )
    ''');

    await db.execute('''
    CREATE TABLE questions (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      categoryId INTEGER NOT NULL,
      questionText TEXT NOT NULL,
      options TEXT NOT NULL,
      correctOptionIndex INTEGER NOT NULL,
      FOREIGN KEY (categoryId) REFERENCES categories (id)
    )
    ''');

    await db.execute('''
    CREATE TABLE results (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      categoryId INTEGER NOT NULL,
      score INTEGER NOT NULL,
      totalQuestions INTEGER NOT NULL,
      date TEXT NOT NULL
    )
    ''');

    await _seedData(db);
  }

  Future<void> _seedData(Database db) async {
    for (var category in QuizData.categories) {
      int catId = await db.insert('categories', {
        'name': category['name'],
        'iconCode': category['iconCode'],
        'parentId': null,
      });

      for (var subCategory in category['subcategories']) {
        await _createSubCategory(db, catId, subCategory['name'], subCategory['questions']);
      }
    }
  }

  Future<void> _createSubCategory(Database db, int parentId, String name, List<List<dynamic>> qs) async {
    int subId = await db.insert('categories', {'name': name, 'iconCode': 'f02d', 'parentId': parentId});
    for (var q in qs) {
      await db.insert('questions', {
        'categoryId': subId,
        'questionText': q[0],
        'options': q[1],
        'correctOptionIndex': q[2],
      });
    }
  }

  // CRUD Operations
  Future<List<QuizCategory>> getMainCategories() async {
    final db = await instance.database;
    final result = await db.query('categories', where: 'parentId IS NULL');
    return result.map((json) => QuizCategory.fromMap(json)).toList();
  }

  Future<List<QuizCategory>> getSubCategories(int parentId) async {
    final db = await instance.database;
    final result = await db.query('categories', where: 'parentId = ?', whereArgs: [parentId]);
    return result.map((json) => QuizCategory.fromMap(json)).toList();
  }

  Future<List<Question>> getQuestions(int categoryId) async {
    final db = await instance.database;
    final result = await db.query('questions', where: 'categoryId = ?', whereArgs: [categoryId]);
    return result.map((json) => Question.fromMap(json)).toList();
  }
  
  Future<int> saveResult(int categoryId, int score, int total) async {
    final db = await instance.database;
    return await db.insert('results', {
      'categoryId': categoryId,
      'score': score,
      'totalQuestions': total,
      'date': DateTime.now().toIso8601String(),
    });
  }

  Future<Map<String, dynamic>> getStats() async {
    final db = await instance.database;
    final results = await db.query('results');
    int totalQuizzes = results.length;
    int totalScore = 0;
    int totalQuestions = 0;
    for (var r in results) {
      totalScore += r['score'] as int;
      totalQuestions += r['totalQuestions'] as int;
    }
    double avg = totalQuestions > 0 ? (totalScore / totalQuestions) * 100 : 0;
    return {'totalQuizzes': totalQuizzes, 'averageAccuracy': avg.toStringAsFixed(1)};
  }
}
