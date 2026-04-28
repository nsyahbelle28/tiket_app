// lib/repositories/booking_repository.dart

import '../models/booking.dart';
import '../services/database_service.dart';
import '../services/api_service.dart';

class BookingRepository {
  final DatabaseService _databaseService = DatabaseService();
  final ApiService _apiService = ApiService();

  Future<int> createBooking(Booking booking, int flightId) async {
    try {
      // Save to API first
      bool apiSuccess = await _apiService.createBooking(booking, flightId);

      if (apiSuccess) {
        // Then save to local database
        return await _databaseService.insertBooking(booking);
      } else {
        throw Exception('API booking failed');
      }
    } catch (e) {
      // Fallback to local database only
      print('API failed, saving to local only: $e');
      return await _databaseService.insertBooking(booking);
    }
  }

  Future<List<Booking>> getBookings() async {
    return await _databaseService.getBookings();
  }

  Future<Booking?> getBookingById(int id) async {
    return await _databaseService.getBooking(id);
  }

  Future<int> updateBooking(Booking booking) async {
    return await _databaseService.updateBooking(booking);
  }

  Future<int> cancelBooking(int id) async {
    Booking? booking = await _databaseService.getBooking(id);
    if (booking != null) {
      booking.status = 'CANCELLED';
      return await _databaseService.updateBooking(booking);
    }
    return 0;
  }
}

// HAPUS class Booking di sini!
// Class Booking harusnya di file models/booking.dart, jangan didefinisikan ulang di sini
