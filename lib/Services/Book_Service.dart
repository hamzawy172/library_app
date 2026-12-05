import 'package:dio/dio.dart';
import 'package:library_app/Models/Book_Model.dart';

class BookService {
  static Dio dio = Dio();

  static Future<BookModel> getbooks() async {
    try {
      Response response = await dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks",
      );
      return BookModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<BookModel> searchname({required String name}) async {
    try {
      Response response = await dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$name",
      );
      return BookModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
