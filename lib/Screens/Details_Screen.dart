import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  Map<String, dynamic> book;
  DetailsScreen({required this.book, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          book["title"],
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          child: Card(
            elevation: 20,
            child: Column(
              children: [
                SizedBox(
                  height: 200,
                  width: 200,
                  child: Image.network(book["imageUrl"]),
                ),
                SizedBox(height: 20),
                Text(
                  book["title"],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(book["author"]),
                SizedBox(height: 10),
                Text(
                  "${book["price"]}\$",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(book["description"]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
