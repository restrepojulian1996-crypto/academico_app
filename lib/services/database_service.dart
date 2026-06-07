import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'academico.db');

    return await openDatabase(
      path,
      version: 5,
      onCreate: (db, version) async {
        print('BASE DE DATOS CREADA');

        await db.execute('''
    CREATE TABLE actividades(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            titulo TEXT,
            descripcion TEXT,
            fecha TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE estudiantes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT,
            correo TEXT,
            programa TEXT,
            semestre TEXT,
            telefono TEXT,
            password TEXT,
            fecha_registro TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE evidencias(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            actividad TEXT,
            estado TEXT,
            fecha_entrega TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 4) {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS evidencias(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              actividad TEXT,
              estado TEXT,
              fecha_entrega TEXT
            )
          ''');
        }
      },
    );
  }

  Future<void> guardarActividad(
    String titulo,
    String descripcion,
    String fecha,
  ) async {
    final db = await database;

    await db.insert('actividades', {
      'titulo': titulo,
      'descripcion': descripcion,
      'fecha': fecha,
    });
  }

  Future<List<Map<String, dynamic>>> obtenerActividades() async {
    final db = await database;
    return await db.query('actividades');
  }

  Future<void> guardarEstudiante({
    required String nombre,
    required String correo,
    required String programa,
    required String semestre,
    required String telefono,
    required String password,
    required String fechaRegistro,
  }) async {
    final db = await database;

    await db.insert('estudiantes', {
      'nombre': nombre,
      'correo': correo,
      'programa': programa,
      'semestre': semestre,
      'telefono': telefono,
      'password': password,
      'fecha_registro': fechaRegistro,
    });
  }

  Future<Map<String, dynamic>?> validarLogin(
    String correo,
    String password,
  ) async {
    final db = await database;

    final resultado = await db.query(
      'estudiantes',
      where: 'correo = ? AND password = ?',
      whereArgs: [correo, password],
    );

    if (resultado.isNotEmpty) {
      return resultado.first;
    }

    return null;
  }

  Future<void> guardarEvidencia(String actividad) async {
    try {
      print('INICIO guardarEvidencia');

      final db = await database;

      print('BD abierta');

      final existe = await db.query(
        'evidencias',
        where: 'actividad = ?',
        whereArgs: [actividad],
      );

      print('Consulta realizada');

      if (existe.isNotEmpty) {
        print('La evidencia ya existe');
        return;
      }

      await db.insert('evidencias', {
        'actividad': actividad,
        'estado': 'Entregada',
        'fecha_entrega': DateTime.now().toString(),
      });

      print('EVIDENCIA GUARDADA');
    } catch (e) {
      print('ERROR: $e');
    }
  }

  Future<bool> evidenciaEntregada(String actividad) async {
    final db = await database;

    final resultado = await db.query(
      'evidencias',
      where: 'actividad = ?',
      whereArgs: [actividad],
    );

    return resultado.isNotEmpty;
  }

  Future<void> eliminarEvidencia(String actividad) async {
    final db = await database;

    await db.delete(
      'evidencias',
      where: 'actividad = ?',
      whereArgs: [actividad],
    );
  }

  Future<void> mostrarEvidencias() async {
    final db = await database;

    final datos = await db.query('evidencias');

    print('====================');
    print('TABLA EVIDENCIAS');
    print(datos);
    print('====================');
  }
}
