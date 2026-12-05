import 'package:flutter/material.dart';
import 'package:library_app/Providers/Book_Provider.dart';
import 'package:library_app/Screens/Details_Screen.dart';
import 'package:library_app/Screens/Search_Screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Book Shop",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchScreen()),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Consumer<BookProvider>(
        builder: (context, value, child) {
          final data = value.getModel?.data;
          if (data == null) {
            value.getbooksprovider();
            return Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: value.getModel!.data.length,
            itemBuilder: (context, index) {
              final book = value.getModel!.data[index];
              return Card(
                elevation: 5,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailsScreen(book: book),
                      ),
                    );
                  },
                  child: ListTile(
                    leading: Image.network(book["imageUrl"]),
                    title: Text(
                      book["title"],
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Price :${book["price"]}\$"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("${book["rate"]}"),
                        Icon(Icons.star, color: Colors.amber),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
