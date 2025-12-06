import 'package:responsi2mobilepaket1h1d023045/helpers/user_info.dart';

class LogoutBloc {
  static Future logout() async {
    await UserInfo().logout();
  }
}
