import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/flight.dart';
import '../models/booking.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  late SupabaseClient _supabase;

  Future<void> initialize() async {
    await Supabase.initialize(
      url: 'YOUR_SUPABASE_URL', // Ganti dengan URL Supabase Anda
      anonKey: 'YOUR_SUPABASE_ANON_KEY', // Ganti dengan Anon Key Anda
    );
    _supabase = Supabase.instance.client;
  }

  Future<List<Flight>> getFlights() async {
    final response = await _supabase
        .from('flights')
        .select()
        .order('departure_time');

    return response.map((data) => Flight.fromMap(data)).toList();
  }

  Future<void> createBooking(Booking booking) async {
    await _supabase.from('bookings').insert(booking.toMap());
  }
}
