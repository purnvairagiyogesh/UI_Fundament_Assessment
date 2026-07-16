import 'package:flutter/material.dart';

import 'book.dart';
import 'book_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("LibraTrack"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // Heading
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text(
              "Available Books",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),

          // Book List
          Expanded(
            child: ListView.builder(
              itemCount: bookList.length,
              itemBuilder: (context, index) {
                return BookCard(
                  book: bookList[index],
                );
              },
            ),
          ),

          // Navigate to Issue Screen
          Padding(
            padding: const EdgeInsets.all(15),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, "/issue");
                },
                icon: const Icon(Icons.library_books),
                label: const Text(
                  "Issue Books",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}