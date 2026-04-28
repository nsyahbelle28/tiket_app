import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/flight.dart';
import '../models/booking.dart';

class ApiService {
  static const String baseUrl = 'http://10.1.9.156/flight_api';
  static const String flightsEndpoint = '$baseUrl/api_flights.php';

  // ========================
  // ✈️ GET FLIGHTS
  // ========================
  Future<List<Flight>> fetchFlights() async {
    try {
      final response = await http.get(Uri.parse(flightsEndpoint));

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        return jsonResponse.map((e) => Flight.fromMap(e)).toList();
      } else {
        throw Exception('Failed to load flights');
      }
    } catch (e) {
      print('Error fetching flights: $e');
      throw Exception(e.toString());
    }
  }

  // ========================
  // 🎫 CREATE BOOKING
  // ========================
  Future<bool> createBooking(Booking booking, int flightId) async {
    try {
      final response = await http.post(
        Uri.parse(flightsEndpoint),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'type': 'booking',
          'flight_id': flightId,
          'passenger_name': booking.passengerName,
          'passenger_email': booking.passengerEmail,
          'passenger_phone': booking.passengerPhone,
          'number_of_seats': booking.numberOfSeats,
          'total_price': booking.totalPrice,
          'status': booking.status,
        }),
      );

      if (response.statusCode == 200) {
        final result = json.decode(response.body);
        return result['success'] == true;
      }
      return false;
    } catch (e) {
      print('Error booking: $e');
      return false;
    }
  }

  // ========================
  // 🔐 REGISTER
  // ========================
  Future<bool> register(String username, String password) async {
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/register.php"),
        body: {"username": username, "password": password},
      );

      print("REGISTER RESPONSE: ${res.body}");

      if (res.statusCode == 200 && res.body.isNotEmpty) {
        final data = jsonDecode(res.body);
        return data["status"] == "success";
      }

      return false;
    } catch (e) {
      print("ERROR REGISTER: $e");
      return false;
    }
  }

  // ========================
  // 🔐 LOGIN (FIX DI SINI 🔥)
  // ========================
  Future<bool> login(String username, String password) async {
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/login.php"),
        body: {"username": username, "password": password},
      );

      print("LOGIN RESPONSE: ${res.body}");

      if (res.statusCode == 200 && res.body.isNotEmpty) {
        final data = jsonDecode(res.body);
        return data["status"] == "success";
      }

      return false;
    } catch (e) {
      print("ERROR LOGIN: $e");
      return false;
    }
  }

  // ========================
  // ✨ DUMMY DATA
  // ========================
  List<Flight> getDummyFlights() {
    return [
      Flight(
        flightNumber: 'GA101',
        airline: 'Garuda Indonesia',
        origin: 'Jakarta (CGK)',
        destination: 'Bali (DPS)',
        departureTime: DateTime.now(),
        arrivalTime: DateTime.now().add(Duration(hours: 2)),
        price: 1500000,
        availableSeats: 50,
      ),
      Flight(
        flightNumber: 'JT202',
        airline: 'Lion Air',
        origin: 'Jakarta (CGK)',
        destination: 'Surabaya (SUB)',
        departureTime: DateTime.now(),
        arrivalTime: DateTime.now().add(Duration(hours: 2)),
        price: 800000,
        availableSeats: 100,
      ),
    ];
  }
}
