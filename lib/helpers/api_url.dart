class ApiUrl {
  static const String baseUrl = 'http://192.168.56.1:8080';
  static const String registrasi = baseUrl + '/registrasi';
  static const String login = baseUrl + '/login';
  static const String listInventaris = baseUrl + '/inventaris_komputer';
  static const String createInventaris = baseUrl + '/inventaris_komputer';

  static String updateInventaris(int id) {
    return baseUrl + '/inventaris_komputer/' + id.toString();
  }

  static String showInventaris(int id) {
    return baseUrl + '/inventaris_komputer/' + id.toString();
  }

  static String deleteInventaris(int id) {
    return baseUrl + '/inventaris_komputer/' + id.toString();
  }
}
