import 'package:flutter/material.dart';
import 'package:library_app/Models/Auth_Model.dart';
import 'package:library_app/Services/Auth_Service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? registerModel;
  AuthModel? loginModel;

  Future<void> registerprovider({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    registerModel = await AuthService.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    notifyListeners();
  }

  Future<void> loginprovider({
    required String email,
    required String password,
  }) async {
    loginModel = await AuthService.login(email: email, password: password);
    notifyListeners();
  }
}
