import '../models/user.dart';

class AuthService {
  static Future<User> loginMobile(String mobile) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return User(id: 'u-$mobile', name: 'Carpool User', email: '$mobile@carpool.app', mobile: mobile);
  }
}