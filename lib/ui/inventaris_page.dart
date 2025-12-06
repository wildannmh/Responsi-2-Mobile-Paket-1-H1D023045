import 'package:flutter/material.dart';
import 'package:responsi2mobilepaket1h1d023045/bloc/inventaris_bloc.dart';
import 'package:responsi2mobilepaket1h1d023045/bloc/logout_bloc.dart';
import 'package:responsi2mobilepaket1h1d023045/model/inventaris.dart';
import 'package:responsi2mobilepaket1h1d023045/ui/inventaris_detail.dart';
import 'package:responsi2mobilepaket1h1d023045/ui/inventaris_form.dart';
import 'package:responsi2mobilepaket1h1d023045/ui/login_page.dart';

class InventarisPage extends StatefulWidget {
  const InventarisPage({Key? key}) : super(key: key);
  @override
  _InventarisPageState createState() => _InventarisPageState();
}

class _InventarisPageState extends State<InventarisPage> {
  final String _title = 'List InvKomp WildanKomp';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_title, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 1,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.add_circle_outline,
              size: 28.0,
              color: Colors.white,
            ),
            onPressed: () async {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InventarisForm()),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.grey.shade700),
              child: const Text(
                'InvKomp WildanKomp',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              trailing: const Icon(Icons.logout, color: Colors.red),
              onTap: () async {
                await LogoutBloc.logout().then(
                  (value) => {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                      (route) => false,
                    ),
                  },
                );
              },
            ),
          ],
        ),
      ),
      body: FutureBuilder<List<Inventaris>>(
        future: InventarisBloc.getInventaris(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.grey),
            );
          }

          if (snapshot.hasError) {
            String errorMessage = snapshot.error.toString();
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: Colors.red,
                      size: 50,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Gagal Memuat Data Inventaris.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Detail Error: $errorMessage',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () => setState(() {}), // Refresh halaman
                      icon: const Icon(Icons.refresh, color: Colors.white),
                      label: const Text(
                        'Coba Lagi',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            return ListInventaris(list: snapshot.data!);
          }

          return const Center(
            child: Text(
              'Inventaris kosong. Silahkan tambahkan data baru.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          );
        },
      ),
    );
  }
}

class ListInventaris extends StatelessWidget {
  final List<Inventaris> list;
  const ListInventaris({Key? key, required this.list}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: list.length,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      itemBuilder: (context, i) {
        return ItemInventaris(inventaris: list[i]);
      },
    );
  }
}

class ItemInventaris extends StatelessWidget {
  final Inventaris inventaris;
  const ItemInventaris({Key? key, required this.inventaris}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => InventarisDetail(inventaris: inventaris),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: ListTile(
          leading: const Icon(Icons.computer, color: Colors.grey, size: 40),
          title: Text(
            inventaris.nama!,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Rp. ${inventaris.harga.toString()}',
                style: const TextStyle(color: Colors.green),
              ),
              Text(
                'Stok: ${inventaris.jumlah.toString()} | Tgl Masuk: ${inventaris.tanggalMasuk!}',
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}
