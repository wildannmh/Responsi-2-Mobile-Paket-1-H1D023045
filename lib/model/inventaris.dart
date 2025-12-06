class Inventaris {
  String? id;
  String? nama;
  var harga;
  var jumlah;
  String? tanggalMasuk;

  Inventaris({this.id, this.nama, this.harga, this.jumlah, this.tanggalMasuk});

  factory Inventaris.fromJson(Map<String, dynamic> obj) {
    return Inventaris(
      id: obj['id'].toString(),
      nama: obj['nama'],
      harga: obj['harga'],
      jumlah: obj['jumlah'],
      tanggalMasuk: obj['tanggal_masuk'],
    );
  }
}
