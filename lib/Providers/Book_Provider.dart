import 'package:flutter/material.dart';
import 'package:library_app/Models/Book_Model.dart';
import 'package:library_app/Services/Book_Service.dart';

class BookProvider extends ChangeNotifier {
  BookModel? getModel;

  Future<void> getbooksprovider() async {
    getModel = await BookService.getbooks();
    notifyListeners();
  }

  Future<void> searchprovider({required String name}) async {
    getModel = await BookService.searchname(name: name);
    notifyListeners();
  }
}
