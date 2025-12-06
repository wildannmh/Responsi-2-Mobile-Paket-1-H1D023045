import 'package:flutter/material.dart';
import 'package:responsi2mobilepaket1h1d023045/bloc/inventaris_bloc.dart';
import 'package:responsi2mobilepaket1h1d023045/model/inventaris.dart';
import 'package:responsi2mobilepaket1h1d023045/ui/inventaris_page.dart';
import 'package:responsi2mobilepaket1h1d023045/widget/warning_dialog.dart';

class InventarisForm extends StatefulWidget {
  final Inventaris? inventaris;
  const InventarisForm({Key? key, this.inventaris}) : super(key: key);

  @override
  _InventarisFormState createState() => _InventarisFormState();
}

class _InventarisFormState extends State<InventarisForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String _judul = "Tambah InvKomp";
  String _tombolSubmit = "SIMPAN";

  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();
  final _jumlahController = TextEditingController();
  final _tanggalMasukController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _isUpdate();
  }

  void _isUpdate() {
    if (widget.inventaris != null) {
      setState(() {
        _judul = "Ubah InvKomp";
        _tombolSubmit = "UBAH";
        _namaController.text = widget.inventaris!.nama!;
        _hargaController.text = widget.inventaris!.harga.toString();
        _jumlahController.text = widget.inventaris!.jumlah.toString();
        _tanggalMasukController.text = widget.inventaris!.tanggalMasuk!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '$_judul WildanKomp',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.grey.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _namaTextField(),
                    const SizedBox(height: 15),
                    _hargaTextField(),
                    const SizedBox(height: 15),
                    _jumlahTextField(),
                    const SizedBox(height: 15),
                    _tanggalMasukTextField(),
                    const SizedBox(height: 30),
                    _buttonSubmit(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget TextFormField untuk Nama
  Widget _namaTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Nama Barang",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefixIcon: const Icon(Icons.devices, color: Colors.grey),
      ),
      keyboardType: TextInputType.text,
      controller: _namaController,
      validator: (value) {
        if (value!.isEmpty) return "Nama Barang harus diisi";
        return null;
      },
    );
  }

  // Widget TextFormField untuk Harga
  Widget _hargaTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Harga",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefixIcon: const Icon(Icons.attach_money, color: Colors.grey),
      ),
      keyboardType: TextInputType.number,
      controller: _hargaController,
      validator: (value) {
        if (value!.isEmpty) return "Harga harus diisi";
        return null;
      },
    );
  }

  // Widget TextFormField untuk Jumlah
  Widget _jumlahTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Jumlah Stok",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefixIcon: const Icon(
          Icons.production_quantity_limits,
          color: Colors.grey,
        ),
      ),
      keyboardType: TextInputType.number,
      controller: _jumlahController,
      validator: (value) {
        if (value!.isEmpty) return "Jumlah harus diisi";
        return null;
      },
    );
  }

  // Widget TextFormField untuk Tanggal Masuk
  Widget _tanggalMasukTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Tanggal Masuk (YYYY-MM-DD)",
        hintText: "Contoh: 2025-12-06",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefixIcon: const Icon(Icons.date_range, color: Colors.grey),
      ),
      keyboardType: TextInputType.datetime,
      controller: _tanggalMasukController,
      validator: (value) {
        if (value!.isEmpty) return "Tanggal Masuk harus diisi";
        return null;
      },
    );
  }

  // Tombol Submit (Simpan/Ubah)
  Widget _buttonSubmit() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey,
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 3,
      ),
      onPressed: _isLoading
          ? null
          : () {
              var validate = _formKey.currentState!.validate();
              if (validate) {
                if (widget.inventaris != null) {
                  _ubah();
                } else {
                  _simpan();
                }
              }
            },
      child: _isLoading
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : Text(
              _tombolSubmit,
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
    );
  }

  void _simpan() {
    setState(() {
      _isLoading = true;
    });

    Inventaris newInventaris = Inventaris(id: null);
    newInventaris.nama = _namaController.text;
    newInventaris.harga = int.parse(_hargaController.text);
    newInventaris.jumlah = int.parse(_jumlahController.text);
    newInventaris.tanggalMasuk = _tanggalMasukController.text;

    InventarisBloc.addInventaris(inventaris: newInventaris)
        .then(
          (value) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (BuildContext context) => const InventarisPage(),
              ),
            );
          },
          onError: (error) {
            showDialog(
              context: context,
              builder: (BuildContext context) => const WarningDialog(
                description: "Simpan gagal, silahkan coba lagi",
              ),
            );
          },
        )
        .whenComplete(() {
          setState(() {
            _isLoading = false;
          });
        });
  }

  void _ubah() {
    setState(() {
      _isLoading = true;
    });

    Inventaris updatedInventaris = Inventaris(id: widget.inventaris!.id!);
    updatedInventaris.nama = _namaController.text;
    updatedInventaris.harga = int.parse(_hargaController.text);
    updatedInventaris.jumlah = int.parse(_jumlahController.text);
    updatedInventaris.tanggalMasuk = _tanggalMasukController.text;

    InventarisBloc.updateInventaris(inventaris: updatedInventaris)
        .then(
          (value) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (BuildContext context) => const InventarisPage(),
              ),
            );
          },
          onError: (error) {
            showDialog(
              context: context,
              builder: (BuildContext context) => const WarningDialog(
                description: "Permintaan ubah data gagal, silahkan coba lagi",
              ),
            );
          },
        )
        .whenComplete(() {
          setState(() {
            _isLoading = false;
          });
        });
  }
}
