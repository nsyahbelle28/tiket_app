import 'package:flutter/material.dart';
import '../controllers/ticket_controller.dart';
import '../models/ticket_model.dart';

class TicketFormPage extends StatefulWidget {
  final TicketController controller;
  final Ticket? ticket;

  const TicketFormPage({super.key, required this.controller, this.ticket});

  @override
  State<TicketFormPage> createState() => _TicketFormPageState();
}

class _TicketFormPageState extends State<TicketFormPage> {
  final namaC = TextEditingController();
  final asalC = TextEditingController();
  final tujuanC = TextEditingController();
  final jamC = TextEditingController();
  final hargaC = TextEditingController();

  bool get isEdit => widget.ticket != null;

  @override
  void initState() {
    super.initState();

    if (isEdit) {
      namaC.text = widget.ticket!.nama;
      asalC.text = widget.ticket!.asal;
      tujuanC.text = widget.ticket!.tujuan;
      jamC.text = widget.ticket!.jam;
      hargaC.text = widget.ticket!.harga;
    }
  }

  void simpan() {
    if (isEdit) {
      widget.controller.updateTicket(
        widget.ticket!.id!,
        namaC.text,
        asalC.text,
        tujuanC.text,
        jamC.text,
        hargaC.text,
      );
    } else {
      widget.controller.addTicket(
        namaC.text,
        asalC.text,
        tujuanC.text,
        jamC.text,
        hargaC.text,
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5), // 💗 soft pink bg

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8BBD0), // soft pink
        elevation: 0,
        title: Text(isEdit ? "Edit Tiket" : "Tambah Tiket"),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 340,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                ),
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
                  "Form Tiket Pesawat",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 15),

                _field("Nama Penumpang", namaC),
                _field("Asal Keberangkatan", asalC),
                _field("Tujuan", tujuanC),
                _field("Jam", jamC),
                _field("Harga", hargaC),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: simpan,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF8BBD0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      isEdit ? "UPDATE TIKET" : "SIMPAN TIKET",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: const Color(0xFFFFF5F8), // soft pink input
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
