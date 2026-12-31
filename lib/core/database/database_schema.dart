class DatabaseSchema {
  DatabaseSchema._();

  static const String databaseName = 'breachly.db';
  static const int databaseVersion = 1;

  static const String preferencesTable = 'user_preferences';
  static const String quizScoresTable = 'quiz_scores';
  static const String checklistTable = 'checklist_progress';
  static const String assessmentTable = 'assessment_history';

  static const String createPreferencesTable = '''
    CREATE TABLE $preferencesTable (
      key TEXT PRIMARY KEY,
      value TEXT NOT NULL
    )
  ''';

  static const String createQuizScoresTable = '''
    CREATE TABLE $quizScoresTable (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      score INTEGER NOT NULL,
      total INTEGER NOT NULL,
      completed_at TEXT NOT NULL
    )
  ''';

  static const String createChecklistTable = '''
    CREATE TABLE $checklistTable (
      task_id TEXT PRIMARY KEY,
      title TEXT NOT NULL,
      note TEXT DEFAULT '',
      is_custom INTEGER NOT NULL DEFAULT 0,
      is_done INTEGER NOT NULL DEFAULT 0
    )
  ''';

  static const String createAssessmentTable = '''
    CREATE TABLE $assessmentTable (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      risk_level TEXT NOT NULL,
      score INTEGER NOT NULL,
      max_score INTEGER NOT NULL,
      assessed_at TEXT NOT NULL
    )
  ''';
}
