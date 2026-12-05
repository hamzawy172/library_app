import 'package:dio/dio.dart';
import 'package:library_app/Models/Auth_Model.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<AuthModel> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
        data: {
          "name": name,
          "email": email,
          "phoneNumber": phone,
          "password": password,
        },
      );
      return AuthModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
        data: {"email": email, "password": password},
      );
      return AuthModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
