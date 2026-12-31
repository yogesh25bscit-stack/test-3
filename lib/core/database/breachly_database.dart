import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'database_schema.dart';

class BreachlyDatabase {
  BreachlyDatabase._();

  static final BreachlyDatabase instance = BreachlyDatabase._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, DatabaseSchema.databaseName);
    _database = await openDatabase(
      path,
      version: DatabaseSchema.databaseVersion,
      onCreate: (db, version) async {
        await db.execute(DatabaseSchema.createPreferencesTable);
        await db.execute(DatabaseSchema.createQuizScoresTable);
        await db.execute(DatabaseSchema.createChecklistTable);
        await db.execute(DatabaseSchema.createAssessmentTable);
      },
    );
    return _database!;
  }

  Future<void> setPreference(String key, String value) async {
    final db = await database;
    await db.insert(
      DatabaseSchema.preferencesTable,
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<String?> getPreference(String key) async {
    final db = await database;
    final rows = await db.query(
      DatabaseSchema.preferencesTable,
      where: 'key = ?',
      whereArgs: [key],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first['value'] as String?;
  }

  Future<int> saveQuizScore(int score, int total) async {
    final db = await database;
    return db.insert(DatabaseSchema.quizScoresTable, {
      'score': score,
      'total': total,
      'completed_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, Object?>>> getQuizScores() async {
    final db = await database;
    return db.query(
      DatabaseSchema.quizScoresTable,
      orderBy: 'id DESC',
    );
  }

  Future<void> upsertChecklistTask({
    required String taskId,
    required String title,
    String note = '',
    bool isCustom = false,
    bool isDone = false,
  }) async {
    final db = await database;
    await db.insert(
      DatabaseSchema.checklistTable,
      {
        'task_id': taskId,
        'title': title,
        'note': note,
        'is_custom': isCustom ? 1 : 0,
        'is_done': isDone ? 1 : 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, Object?>>> getChecklistTasks() async {
    final db = await database;
    return db.query(DatabaseSchema.checklistTable);
  }

  Future<int> saveAssessment({
    required String riskLevel,
    required int score,
    required int maxScore,
  }) async {
    final db = await database;
    return db.insert(DatabaseSchema.assessmentTable, {
      'risk_level': riskLevel,
      'score': score,
      'max_score': maxScore,
      'assessed_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, Object?>>> getAssessmentHistory() async {
    final db = await database;
    return db.query(
      DatabaseSchema.assessmentTable,
      orderBy: 'id DESC',
    );
  }
}
