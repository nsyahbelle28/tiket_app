import 'package:flutter/material.dart';
import '../controllers/ticket_controller.dart';
import 'ticket_form_page.dart';
import 'ticket_detail_page.dart';
import 'login_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final controller = TicketController();

  void refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final data = controller.getTickets();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8BBD0),

        // 🔙 PANAH KIRI (LOGOUT STYLE)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
              (route) => false,
            );
          },
        ),

        title: const Text("✈️ Tiket Pesawat"),
        centerTitle: true,
      ),

      body: data.isEmpty
          ? const Center(child: Text("Belum ada tiket ✈️"))
          : ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, i) {
                final t = data[i];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TicketDetailPage(ticket: t),
                      ),
                    );
                  },

                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t.nama,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Text("${t.asal} → ${t.tujuan}"),
                        Text("🕒 ${t.jam}"),
                        Text("💰 Rp ${t.harga}"),

                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              controller.deleteTicket(t.id!);
                              refresh();
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFF8BBD0),
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TicketFormPage(controller: controller),
            ),
          );
          refresh();
        },
      ),
    );
  }
}
