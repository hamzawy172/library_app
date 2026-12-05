import 'package:flutter/material.dart';
import 'package:library_app/Providers/Book_Provider.dart';
import 'package:library_app/Screens/Details_Screen.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search Page",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Consumer<BookProvider>(
        builder: (context, value, child) {
          return Column(
            children: [
              SizedBox(height: 40),
              Padding(
                padding: EdgeInsetsGeometry.all(16),
                child: TextField(
                  onChanged: (v) {
                    if (v.isEmpty) {
                      value.getbooksprovider();
                    } else {
                      value.searchprovider(name: v);
                    }
                  },
                  //commit 1
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    label: Text("title"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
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
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
