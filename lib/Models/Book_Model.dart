class BookModel {
  List<dynamic> data;

  BookModel({required this.data});

  factory BookModel.fromjson(List<dynamic> json) {
    return BookModel(data: json);
  }
}
