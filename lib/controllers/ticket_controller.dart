import '../models/ticket_model.dart';

class TicketController {
  List<Ticket> tickets = [];
  int _id = 1;

  void addTicket(
    String nama,
    String asal,
    String tujuan,
    String jam,
    String harga,
  ) {
    tickets.add(
      Ticket(
        id: _id++,
        nama: nama,
        asal: asal,
        tujuan: tujuan,
        jam: jam,
        harga: harga,
      ),
    );
  }

  List<Ticket> getTickets() => tickets;

  void deleteTicket(int id) {
    tickets.removeWhere((t) => t.id == id);
  }

  void updateTicket(
    int id,
    String nama,
    String asal,
    String tujuan,
    String jam,
    String harga,
  ) {
    final index = tickets.indexWhere((t) => t.id == id);

    if (index != -1) {
      tickets[index] = Ticket(
        id: id,
        nama: nama,
        asal: asal,
        tujuan: tujuan,
        jam: jam,
        harga: harga,
      );
    }
  }

  Ticket? getById(int id) {
    return tickets.firstWhere((t) => t.id == id);
  }
}
