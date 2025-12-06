import 'package:flutter/material.dart';
import 'package:responsi2mobilepaket1h1d023045/bloc/inventaris_bloc.dart';
import 'package:responsi2mobilepaket1h1d023045/model/inventaris.dart';
import 'package:responsi2mobilepaket1h1d023045/ui/inventaris_form.dart';
import 'package:responsi2mobilepaket1h1d023045/ui/inventaris_page.dart';
import 'package:responsi2mobilepaket1h1d023045/widget/warning_dialog.dart';

class InventarisDetail extends StatefulWidget {
  final Inventaris inventaris;
  const InventarisDetail({Key? key, required this.inventaris})
    : super(key: key);

  @override
  _InventarisDetailState createState() => _InventarisDetailState();
}

class _InventarisDetailState extends State<InventarisDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail InvKomp WildanKomp',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.grey.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Icon(
                        Icons.desktop_windows,
                        size: 60,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "Nama: ${widget.inventaris.nama}",
                      style: const TextStyle(
                        fontSize: 22.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(color: Colors.grey),
                    _buildDetailRow(
                      "Harga",
                      "Rp. ${widget.inventaris.harga.toString()}",
                      Icons.money,
                    ),
                    _buildDetailRow(
                      "Jumlah Stok",
                      widget.inventaris.jumlah.toString(),
                      Icons.numbers,
                    ),
                    _buildDetailRow(
                      "Tanggal Masuk",
                      widget.inventaris.tanggalMasuk!,
                      Icons.calendar_month,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            _tombolHapusEdit(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 20),
          const SizedBox(width: 10),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 16.0))),
        ],
      ),
    );
  }

  Widget _tombolHapusEdit() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      InventarisForm(inventaris: widget.inventaris),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            icon: const Icon(Icons.edit, color: Colors.white),
            label: const Text(
              "EDIT",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => confirmHapus(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            icon: const Icon(Icons.delete, color: Colors.white),
            label: const Text(
              "DELETE",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  void confirmHapus() {
    AlertDialog alertDialog = AlertDialog(
      title: const Text("Konfirmasi Hapus"),
      content: const Text("Yakin ingin menghapus data inventaris ini?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Batal"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () {
            InventarisBloc.deleteInventaris(
              id: int.parse(widget.inventaris.id!),
            ).then(
              (value) => {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const InventarisPage(),
                  ),
                  (route) => false,
                ),
              },
              onError: (error) {
                Navigator.pop(context); // Tutup dialog konfirmasi
                showDialog(
                  context: context,
                  builder: (BuildContext context) => const WarningDialog(
                    description: "Hapus gagal, silahkan coba lagi",
                  ),
                );
              },
            );
          },
          child: const Text("Ya, Hapus", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
    showDialog(builder: (context) => alertDialog, context: context);
  }
}
