import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/trip_record.dart';
import '../models/vehicle_type.dart';

class DatabaseService {
  static Database? _database;
  static const String _databaseName = 'drivetrack.db';
  static const int _databaseVersion = 1;

  // Table names
  static const String _vehicleTypesTable = 'vehicle_types';
  static const String _tripRecordsTable = 'trip_records';

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    // Create vehicle_types table
    await db.execute('''
      CREATE TABLE $_vehicleTypesTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        icon TEXT NOT NULL
      )
    ''');

    // Create trip_records table
    await db.execute('''
      CREATE TABLE $_tripRecordsTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date INTEGER NOT NULL,
        distance REAL NOT NULL,
        purpose TEXT NOT NULL,
        expense REAL NOT NULL,
        vehicle_type_id INTEGER NOT NULL,
        notes TEXT,
        created_at INTEGER NOT NULL,
        FOREIGN KEY (vehicle_type_id) REFERENCES $_vehicleTypesTable (id)
      )
    ''');

    // Insert default vehicle types
    await _insertDefaultVehicleTypes(db);
  }

  static Future<void> _insertDefaultVehicleTypes(Database db) async {
    final defaultTypes = [
      {'name': 'รถยนต์', 'icon': '🚗'},
      {'name': 'รถจักรยานยนต์', 'icon': '🏍️'},
      {'name': 'รถบรรทุก', 'icon': '🚚'},
      {'name': 'รถตู้', 'icon': '🚐'},
    ];

    for (var type in defaultTypes) {
      await db.insert(_vehicleTypesTable, type);
    }
  }

  // Vehicle Types CRUD
  static Future<List<VehicleType>> getVehicleTypes() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(_vehicleTypesTable);
    return List.generate(maps.length, (i) => VehicleType.fromMap(maps[i]));
  }

  static Future<VehicleType?> getVehicleTypeById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _vehicleTypesTable,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return VehicleType.fromMap(maps.first);
    }
    return null;
  }

  // Trip Records CRUD
  static Future<int> insertTripRecord(TripRecord record) async {
    final db = await database;
    return await db.insert(_tripRecordsTable, record.toMap());
  }

  static Future<List<TripRecord>> getTripRecords({
    String? searchQuery,
    int? vehicleTypeId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await database;
    String whereClause = '';
    List<dynamic> whereArgs = [];

    List<String> conditions = [];

    if (searchQuery != null && searchQuery.isNotEmpty) {
      conditions.add('purpose LIKE ?');
      whereArgs.add('%$searchQuery%');
    }

    if (vehicleTypeId != null) {
      conditions.add('vehicle_type_id = ?');
      whereArgs.add(vehicleTypeId);
    }

    if (startDate != null) {
      conditions.add('date >= ?');
      whereArgs.add(startDate.millisecondsSinceEpoch);
    }

    if (endDate != null) {
      conditions.add('date <= ?');
      whereArgs.add(endDate.millisecondsSinceEpoch);
    }

    if (conditions.isNotEmpty) {
      whereClause = conditions.join(' AND ');
    }

    final List<Map<String, dynamic>> maps = await db.query(
      _tripRecordsTable,
      where: whereClause.isEmpty ? null : whereClause,
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      orderBy: 'date DESC',
    );

    return List.generate(maps.length, (i) => TripRecord.fromMap(maps[i]));
  }

  static Future<TripRecord?> getTripRecordById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tripRecordsTable,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return TripRecord.fromMap(maps.first);
    }
    return null;
  }

  static Future<int> updateTripRecord(TripRecord record) async {
    final db = await database;
    return await db.update(
      _tripRecordsTable,
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  static Future<int> deleteTripRecord(int id) async {
    final db = await database;
    return await db.delete(_tripRecordsTable, where: 'id = ?', whereArgs: [id]);
  }

  // Dashboard Statistics
  static Future<Map<String, dynamic>> getDashboardStats() async {
    final db = await database;

    // Total trips
    final totalTripsResult = await db.rawQuery(
      'SELECT COUNT(*) as count FROM $_tripRecordsTable',
    );
    final totalTrips = totalTripsResult.first['count'] as int;

    // Total distance
    final totalDistanceResult = await db.rawQuery(
      'SELECT SUM(distance) as total FROM $_tripRecordsTable',
    );
    final totalDistance =
        (totalDistanceResult.first['total'] as double?) ?? 0.0;

    // Total expense
    final totalExpenseResult = await db.rawQuery(
      'SELECT SUM(expense) as total FROM $_tripRecordsTable',
    );
    final totalExpense = (totalExpenseResult.first['total'] as double?) ?? 0.0;

    // Trips by vehicle type
    final tripsByVehicleResult = await db.rawQuery('''
      SELECT vt.name, vt.icon, COUNT(tr.id) as count
      FROM $_vehicleTypesTable vt
      LEFT JOIN $_tripRecordsTable tr ON vt.id = tr.vehicle_type_id
      GROUP BY vt.id, vt.name, vt.icon
    ''');

    return {
      'totalTrips': totalTrips,
      'totalDistance': totalDistance,
      'totalExpense': totalExpense,
      'tripsByVehicle': tripsByVehicleResult,
    };
  }
}
