import 'package:flutter/material.dart';
import '../models/ticket_model.dart';

class TicketDetailPage extends StatelessWidget {
  final Ticket ticket;

  const TicketDetailPage({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5),

      appBar: AppBar(title: const Text("Detail Tiket ✈️")),

      body: Center(
        child: Container(
          width: 340,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.flight_takeoff,
                size: 45,
                color: Color(0xFFF8BBD0),
              ),

              const SizedBox(height: 10),

              const Text(
                "BOARDING PASS",
                style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
              ),

              const Divider(height: 25),

              _row("Nama", ticket.nama),
              _row("Asal", ticket.asal),
              _row("Tujuan", ticket.tujuan),
              _row("Jam", ticket.jam),
              _row("Harga", "Rp ${ticket.harga}"),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF0F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    "QR CODE TIKET",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black45,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Flutter Airline • E-Ticket",
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value),
        ],
      ),
    );
  }
}
