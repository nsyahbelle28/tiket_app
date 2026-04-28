// lib/models/flight.dart
class Flight {
  int? id;
  String flightNumber;
  String airline;
  String origin;
  String destination;
  DateTime departureTime;
  DateTime arrivalTime;
  double price;
  int availableSeats;

  Flight({
    this.id,
    required this.flightNumber,
    required this.airline,
    required this.origin,
    required this.destination,
    required this.departureTime,
    required this.arrivalTime,
    required this.price,
    required this.availableSeats,
  });

  // Method untuk mengubah Flight ke Map (untuk database)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'flightNumber': flightNumber,
      'airline': airline,
      'origin': origin,
      'destination': destination,
      'departureTime': departureTime.toIso8601String(),
      'arrivalTime': arrivalTime.toIso8601String(),
      'price': price,
      'availableSeats': availableSeats,
    };
  }

  // Method untuk mengubah Map ke Flight (dari database)
  factory Flight.fromMap(Map<String, dynamic> map) {
    return Flight(
      id: map['id'],
      flightNumber: map['flightNumber'] ?? '',
      airline: map['airline'] ?? '',
      origin: map['origin'] ?? '',
      destination: map['destination'] ?? '',
      departureTime: map['departureTime'] != null
          ? DateTime.parse(map['departureTime'])
          : DateTime.now(),
      arrivalTime: map['arrivalTime'] != null
          ? DateTime.parse(map['arrivalTime'])
          : DateTime.now(),
      price: (map['price'] ?? 0).toDouble(),
      availableSeats: map['availableSeats'] ?? 0,
    );
  }

  // Method untuk mengubah JSON ke Flight (dari API)
  factory Flight.fromJson(Map<String, dynamic> json) {
    return Flight(
      id: json['id'],
      flightNumber: json['flightNumber'] ?? json['flight_number'] ?? '',
      airline: json['airline'] ?? '',
      origin: json['origin'] ?? '',
      destination: json['destination'] ?? '',
      departureTime: json['departureTime'] != null
          ? DateTime.parse(json['departureTime'])
          : (json['departure_time'] != null
                ? DateTime.parse(json['departure_time'])
                : DateTime.now()),
      arrivalTime: json['arrivalTime'] != null
          ? DateTime.parse(json['arrivalTime'])
          : (json['arrival_time'] != null
                ? DateTime.parse(json['arrival_time'])
                : DateTime.now()),
      price: (json['price'] ?? 0).toDouble(),
      availableSeats: json['availableSeats'] ?? json['available_seats'] ?? 0,
    );
  }

  // Method untuk mengubah Flight ke JSON (untuk API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'flightNumber': flightNumber,
      'airline': airline,
      'origin': origin,
      'destination': destination,
      'departureTime': departureTime.toIso8601String(),
      'arrivalTime': arrivalTime.toIso8601String(),
      'price': price,
      'availableSeats': availableSeats,
    };
  }
}
