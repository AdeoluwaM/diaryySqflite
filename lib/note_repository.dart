import 'package:dairyysqflite/note.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class NotesRepository {
  static const _dbname = 'notes_database.db';
  static const _tableName = 'notes';

  Future<Database> _database() async {
    final database = openDatabase(
      join(await getDatabasesPath(), _dbname),
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE $_tableName(id INTEGER PRIMARY KEY, title TEXT, description TEXT, createdAt TEXT)
          '''
        );
      },
      version: 1,
    );
    return database;
  }

  // Future<Note> insertDog ({required Note note}) async {
  insert({required Note note}) async {
    final db = await _database();
    await db.insert(
      _tableName,
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Note>> getNotes() async {
    final db = await _database();
    final List<Map<String, dynamic>> maps = await db.query(_tableName); // Use _tableName, not 'notes'

    return maps.map((map) {
      return Note(
        id: map['id'] as int?,
        title: map['title'] ?? '',
        description: map['description'] ?? '',
        createdAt: map['createdAt'] != null
            ? DateTime.parse(map['createdAt'] as String)
            : DateTime.now(),
      );
    }).toList();
  }

  // Future<List<Note>> getNotes() async {
  // Future<List<Note>> getNotes() async {
  //   final db = await _database();
  //
  //   final List<Map<String, dynamic>> maps = await db.query(_tableName);
  //
  //   // return [
  //   //   for (final {'id': id as int, 'title': title as String, 'description': description as String}
  //   //   in maps)
  //   //     Note(title: title, description: description, createdAt: DateTime.now()),
  //   // ];
  //   /**/
  //   return List.generate(maps.length, (i) {
  //     return Note(
  //       id: maps[i]['id'] as int,
  //       title: maps[i]['title'] as String,
  //       description: maps[i]['description'] as String,
  //       createdAt: DateTime.parse(maps[i]['createdAt']),
  //     );
  //   });
  // }
}
