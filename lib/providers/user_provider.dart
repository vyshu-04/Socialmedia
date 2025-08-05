import 'package:flutter/widgets.dart';
import 'package:socialmedia/models/user.dart';
import 'package:socialmedia/resources/auth_methods.dart';

class UserProvider with ChangeNotifier {
  User? _user;
  final AuthMethods _authMethods = AuthMethods();

  // Make getUser nullable to avoid null runtime crashes
  User? get getUser => _user;

  Future<void> refreshUser() async {
    User? user = await _authMethods.getUserDetails();
    _user = user;
    notifyListeners();
  }
}
