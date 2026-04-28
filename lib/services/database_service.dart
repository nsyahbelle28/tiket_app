// lib/services/database_service.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/flight.dart';
import '../models/booking.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'flight_booking.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE flights(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        flightNumber TEXT,
        airline TEXT,
        origin TEXT,
        destination TEXT,
        departureTime TEXT,
        arrivalTime TEXT,
        price REAL,
        availableSeats INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE bookings(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        flightId INTEGER,
        passengerName TEXT,
        passengerEmail TEXT,
        passengerPhone TEXT,
        numberOfSeats INTEGER,
        totalPrice REAL,
        bookingDate TEXT,
        status TEXT
      )
    ''');
  }

  // Flight operations
  Future<void> clearFlights() async {
    Database db = await database;
    await db.delete('flights');
  }

  Future<void> insertFlight(Flight flight) async {
    Database db = await database;
    await db.insert('flights', flight.toMap());
  }

  Future<void> updateFlight(Flight flight) async {
    Database db = await database;
    await db.update(
      'flights',
      flight.toMap(),
      where: 'id = ?',
      whereArgs: [flight.id],
    );
  }

  Future<Flight?> getFlight(int id) async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'flights',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Flight.fromMap(maps.first);
    }
    return null;
  }

  Future<List<Flight>> getFlights() async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query('flights');
    return List.generate(maps.length, (i) => Flight.fromMap(maps[i]));
  }

  // Booking operations
  Future<int> insertBooking(Booking booking) async {
    Database db = await database;
    return await db.insert('bookings', booking.toMap());
  }

  Future<List<Booking>> getBookings() async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query('bookings');
    return List.generate(maps.length, (i) => Booking.fromMap(maps[i]));
  }

  Future<int> updateBooking(Booking booking) async {
    Database db = await database;
    return await db.update(
      'bookings',
      booking.toMap(),
      where: 'id = ?',
      whereArgs: [booking.id],
    );
  }

  Future<int> deleteBooking(int id) async {
    Database db = await database;
    return await db.delete('bookings', where: 'id = ?', whereArgs: [id]);
  }

  // INI METHOD YANG DIPANGGIL - TAMBAHKAN INI!
  Future<Booking?> getBooking(int id) async {
    try {
      Database db = await database;
      final List<Map<String, dynamic>> maps = await db.query(
        'bookings',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return Booking.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      print('Error getting booking: $e');
      return null;
    }
  }
}
