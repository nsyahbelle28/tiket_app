class Ticket {
  int? id;
  String nama;
  String asal;
  String tujuan;
  String jam;
  String harga;

  Ticket({
    this.id,
    required this.nama,
    required this.asal,
    required this.tujuan,
    required this.jam,
    required this.harga,
  });
}
