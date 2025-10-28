import 'package:flutter/foundation.dart';
import '../models/user.dart';

class AppState extends ChangeNotifier {
  User? currentUser;

  bool get isLoggedIn => currentUser != null;

  void setUser(User user) {
    currentUser = user;
    notifyListeners();
  }

  void logout() {
    currentUser = null;
    notifyListeners();
  }
}