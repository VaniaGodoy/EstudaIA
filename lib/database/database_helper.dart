import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/materia.dart';
import '../models/tarefa.dart';
import '../models/prova.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('estudaia.db');

    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 4,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE materias(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nome TEXT NOT NULL
    )
    ''');

    await db.execute('''
    CREATE TABLE tarefas(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      titulo TEXT NOT NULL,
      materia TEXT NOT NULL,
      data TEXT NOT NULL,
      prioridade TEXT NOT NULL,
      concluida INTEGER NOT NULL
    )
    ''');

    await db.execute('''
    CREATE TABLE provas(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      materia TEXT,
      data TEXT
    )
    ''');
  }

  // -------- MATÉRIAS --------

  Future<int> inserirMateria(Materia materia) async {
    final db = await database;

    return await db.insert('materias', materia.toMap());
  }

  Future<List<Materia>> listarMaterias() async {
    final db = await database;

    final resultado = await db.query('materias');

    return resultado.map((e) => Materia.fromMap(e)).toList();
  }

  // -------- TAREFAS --------

  Future<int> inserirTarefa(Tarefa tarefa) async {
    final db = await database;

    return await db.insert('tarefas', tarefa.toMap());
  }

  Future<List<Tarefa>> listarTarefas() async {
    final db = await database;

    final resultado = await db.query('tarefas');

    return resultado.map((e) => Tarefa.fromMap(e)).toList();
  }

  Future<void> excluirMateria(int id) async {
    final db = await database;

    await db.delete('materias', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> concluirTarefa(int id) async {
    final db = await database;

    await db.update(
      'tarefas',
      {'concluida': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> excluirTarefa(int id) async {
    final db = await database;

    await db.delete('tarefas', where: 'id = ?', whereArgs: [id]);
  }

  // -------- PROVAS --------

  Future<int> inserirProva(Prova prova) async {
    final db = await database;

    return await db.insert('provas', prova.toMap());
  }

  Future<List<Prova>> listarProvas() async {
    final db = await database;

    final resultado = await db.query('provas');

    return resultado.map((e) => Prova.fromMap(e)).toList();
  }

  Future<void> excluirProva(int id) async {
    final db = await database;

    await db.delete('provas', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 4) {
      await db.execute('''
      CREATE TABLE provas(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        materia TEXT,
        data TEXT
      )
      ''');
    }
  }
}
