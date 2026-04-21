import 'dart:async';
import 'dart:convert';

import 'package:debugger/core/exceptions/database_exception.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

const idDebugger = "id";
const queryDebugger = "query";
const responseDebugger = 'response';
const timeDebugger = 'timestamp';
const isBookmarkedDebugger = 'isBookmarked';
const tableDebugger = 'debug';
const databaseName = 'debugger.db';

class DatabaseService {
  DatabaseService();

  /// create a [singleton] instance meaning only one instance of this class in the entire app.
  static final DatabaseService instance = DatabaseService._init();
  //stores the actual db.
  static Database? _database;
  //prvents creating objets
  DatabaseService._init();

  // is a getter because opening db takes times that is why we return future like final db = await database;
  Future<Database> get database async {
    // if db is created just return the db.
    if (_database != null) return _database!;
    // else if not created then call initDb and store the values in database
    _database = await _initDB(databaseName);
    return _database!;
  }

  Future<Database?> _initDB(String databaseName) async {
    try {
      String path = join(await getDatabasesPath(), databaseName);
      return await openDatabase(
        path,
        version: 1,
        onCreate: onCreateDatabase,
      );
    } on DatabaseException catch (db) {
      throw ErrorHandling.fromDatabaseError(db);
    } catch (e) {
      throw ErrorHandling(errorMessage: 'Error initializing database: $e');
    }
  }

  Future<void> onCreateDatabase(Database db, int version) async {
    try {
      await db.execute(
          "CREATE TABLE $tableDebugger($idDebugger INTEGER PRIMARY KEY AUTOINCREMENT, $queryDebugger TEXT, $responseDebugger TEXT, $timeDebugger INTEGER, $isBookmarkedDebugger INTEGER)");
    } on DatabaseException catch (db) {
      throw ErrorHandling.fromDatabaseError(db);
    } catch (e) {
      throw ErrorHandling(errorMessage: 'Error creating database: $e');
    }
  }

  Future<Map<String, dynamic>?> getCache(String query) async {
    final db = await database;
    try {
      final result = await db
          .query(tableDebugger, where: 'query= ? ', whereArgs: ['query']);
      if (result.isNotEmpty) {
        return jsonDecode(result.first['response_json'] as String);
      }
    } on DatabaseException catch (db) {
      throw ErrorHandling.fromDatabaseError(db);
    } catch (e) {
      throw ErrorHandling(errorMessage: 'Error getting data: $e');
    }
    return null;
  }

  Future<void> insertCache(String query, Map<String, dynamic> json) async {
    final db = await database;
    try {
      await db.insert(
        tableDebugger,
        {
          'query': query,

          /// [jsonEncode] converts map to json string for storing in text column
          'response_json': jsonEncode(json),
          'timestamp': DateTime.now().millisecondsSinceEpoch ~/ 1000,
          'is_bookmarked': 0,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } on DatabaseException catch (db) {
      throw ErrorHandling.fromDatabaseError(db);
    } catch (e) {
      throw ErrorHandling(errorMessage: 'Error inserting data: $e');
    }
  }

  Future<List<Map<String, dynamic>>> getHistory() async {
    final db = await database;
    return await db.query(tableDebugger, orderBy: 'timestamp');
  }

  Future<void> deleteCache() async {
    final db = await database;
    try {
      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final expiry = now - (24 * 60 * 60);

      await db.delete(tableDebugger, where: 'timestamp<?', whereArgs: [expiry]);
    } on DatabaseException catch (db) {
      throw ErrorHandling.fromDatabaseError(db);
    } catch (e) {
      throw ErrorHandling(errorMessage: 'Error delete cached data: $e');
    }
  }

  Future<void> deleteItem() async {
    final db = await database;
    try {
      await db.delete(tableDebugger, where: 'id = ?', whereArgs: [1]);
    } on DatabaseException catch (db) {
      throw ErrorHandling.fromDatabaseError(db);
    } catch (e) {
      throw ErrorHandling(errorMessage: 'Error deleting item: $e');
    }
  }
}
