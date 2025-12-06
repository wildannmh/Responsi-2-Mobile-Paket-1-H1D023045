# Responsi 2 Mobile Paket 1 H1D023045
<h1>
  Nama: Wildan Munawwar Habib<br>
  NIM: H1D023045<br>
  Shift Baru: Shift E<br>
  Shift Awal: Shift F
</h1>

## Video Demo Aplikasi

https://github.com/user-attachments/assets/a1b597b8-3c76-4481-9d40-096500883fd4

## Spesifikasi RESTful API (CodeIgniter 4)

Backend diimplementasikan menggunakan **CodeIgniter 4** dan terhubung dengan database **`responsi2_api`**. Alamat dasar API yang digunakan adalah `http://192.168.56.1:8080`.

| Keterangan | Detail |
| :--- | :--- |
| **URL Base API** | `http://192.168.56.1:8080` |
| **Database** | `responsi2_api` |
| **Teknologi Backend** | CodeIgniter 4 |

### A. Autentikasi (Registrasi & Login)

| EndPoint | Method | Body (Request) | Keterangan |
| :--- | :--- | :--- | :--- |
| `/registrasi` | `POST` | `nama`, `email`, `password` | Membuat akun member baru. |
| `/login` | `POST` | `email`, `password` | Mendapatkan `token` dan `userID` untuk otorisasi. |

### B. CRUD Inventaris Komputer

Semua *endpoint* CRUD memerlukan **Header Authorization** (`Bearer <token>`) yang didapatkan dari proses Login.

| EndPoint | Method | Field Data | Keterangan |
| :--- | :--- | :--- | :--- |
| `/inventaris_komputer` | `POST` | `nama`, `harga`, `jumlah`, `tanggal_masuk` | **Create**: Menambah data inventaris baru. |
| `/inventaris_komputer` | `GET` | (Tidak ada) | **Read**: Menampilkan semua list inventaris. |
| `/inventaris_komputer/{id}` | `GET` | (Tidak ada) | **Read**: Menampilkan detail inventaris. |
| `/inventaris_komputer/{id}` | `PUT` | `nama`, `harga`, `jumlah`, `tanggal_masuk` | **Update**: Mengubah data inventaris berdasarkan ID. |
| `/inventaris_komputer/{id}` | `DELETE` | (Tidak ada) | **Delete**: Menghapus data inventaris. |

-----

## Penjelasan Kode Aplikasi Flutter

Aplikasi Flutter dibangun dengan arsitektur **BLoC** (Business Logic Component) untuk memisahkan logika (koneksi API) dari tampilan (UI).

### 1\. File Model & Helper

| File | Fungsi Utama | Penjelasan Implementasi |
| :--- | :--- | :--- |
| `model/inventaris.dart` | `factory Inventaris.fromJson()` | Digunakan untuk memetakan data JSON yang diterima dari API ke objek Dart `Inventaris` dengan 4 field utama (`nama`, `harga`, `jumlah`, `tanggalMasuk`). |
| `helpers/api_url.dart` | `static const String baseUrl` | Menetapkan alamat root server API. Digunakan oleh semua BLoC untuk membentuk *endpoint* penuh. |
| `helpers/user_info.dart` | `setToken()`/`getToken()` | Digunakan untuk menyimpan dan mengambil `token` otorisasi ke/dari `shared_preferences` untuk menjaga status login. |
| `helpers/api.dart` | `post()`/`get()`/`put()`/`delete()` | Fungsi dasar komunikasi HTTP. Secara otomatis menambahkan **`Authorization: Bearer <token>`** pada *request* dan menangani *Error Handling* (mis. `FetchDataException` untuk status code 404/500). |

### 2\. File BLoC (Business Logic)

| File | Fungsi Kunci | Penjelasan Implementasi |
| :--- | :--- | :--- |
| `inventaris_bloc.dart` | `getInventaris()` | Memanggil `Api().get(ApiUrl.listInventaris)` untuk mengambil semua data inventaris dan mengembalikannya sebagai `Future<List<Inventaris>>`. |
| `inventaris_bloc.dart` | `addInventaris()` | Memanggil `Api().post(ApiUrl.createInventaris, body)` untuk mengirim data dari `InventarisForm` ke server. |
| `inventaris_bloc.dart` | `updateInventaris()` | Memanggil `Api().put(ApiUrl.updateInventaris/{id}, body)` untuk memproses perubahan data barang. |
| `inventaris_bloc.dart` | `deleteInventaris()` | Memanggil `Api().delete(ApiUrl.deleteInventaris/{id})` untuk menghapus data berdasarkan ID. |

### 3\. File UI (Tampilan)

| File | Widget/Fungsi Kunci | Penjelasan Implementasi |
| :--- | :--- | :--- |
| `login_page.dart` | `_submit()` | Memanggil `LoginBloc.login()`. Jika berhasil, token disimpan dan pengguna dinavigasikan ke `InventarisPage()`. |
| `inventaris_page.dart` | `FutureBuilder` | Mengambil data inventaris menggunakan `InventarisBloc.getInventaris()`. Menampilkan `ListInventaris` saat data tersedia, dan menampilkan *error* atau *loading* state. |
| `inventaris_page.dart` | `ItemInventaris` | Merupakan tampilan Card di list. Menampilkan **Nama, Harga, Stok, dan Tgl Masuk**. Dapat diklik untuk navigasi ke `InventarisDetail`. |
| `inventaris_form.dart` | `_simpan()` & `_ubah()` | Logika untuk mengumpulkan 4 field input. `_simpan()` memanggil `addInventaris()`, sementara `_ubah()` memanggil `updateInventaris()`. |
| `inventaris_detail.dart`| `confirmHapus()` | Menampilkan dialog konfirmasi. Jika disetujui, memanggil `InventarisBloc.deleteInventaris(id)` dan mengarahkan kembali ke `InventarisPage`. |

-----
