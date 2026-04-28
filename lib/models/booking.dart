// lib/models/booking.dart
class Booking {
  int? id;
  int flightId;
  String passengerName;
  String passengerEmail;
  String passengerPhone;
  int numberOfSeats;
  double totalPrice;
  DateTime bookingDate;
  String status;

  Booking({
    this.id,
    required this.flightId,
    required this.passengerName,
    required this.passengerEmail,
    required this.passengerPhone,
    required this.numberOfSeats,
    required this.totalPrice,
    required this.bookingDate,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'flightId': flightId,
      'passengerName': passengerName,
      'passengerEmail': passengerEmail,
      'passengerPhone': passengerPhone,
      'numberOfSeats': numberOfSeats,
      'totalPrice': totalPrice,
      'bookingDate': bookingDate.toIso8601String(),
      'status': status,
    };
  }

  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'],
      flightId: map['flightId'] ?? map['flight_id'] ?? 0,
      passengerName: map['passengerName'] ?? map['passenger_name'] ?? '',
      passengerEmail: map['passengerEmail'] ?? map['passenger_email'] ?? '',
      passengerPhone: map['passengerPhone'] ?? map['passenger_phone'] ?? '',
      numberOfSeats: map['numberOfSeats'] ?? map['number_of_seats'] ?? 0,
      totalPrice: (map['totalPrice'] ?? map['total_price'] ?? 0).toDouble(),
      bookingDate: map['bookingDate'] != null
          ? DateTime.parse(map['bookingDate'])
          : (map['booking_date'] != null
                ? DateTime.parse(map['booking_date'])
                : DateTime.now()),
      status: map['status'] ?? 'CONFIRMED',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'flightId': flightId,
      'passengerName': passengerName,
      'passengerEmail': passengerEmail,
      'passengerPhone': passengerPhone,
      'numberOfSeats': numberOfSeats,
      'totalPrice': totalPrice,
      'bookingDate': bookingDate.toIso8601String(),
      'status': status,
    };
  }
}
