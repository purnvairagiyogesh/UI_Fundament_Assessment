import 'package:flutter/material.dart';

import 'book.dart';
import 'book_card.dart';

class IssueScreen extends StatefulWidget {
  const IssueScreen({super.key});

  @override
  State<IssueScreen> createState() => _IssueScreenState();
}

class _IssueScreenState extends State<IssueScreen> {

  List<Book> issuedBooks = [];

  double totalFee = 0;

  void issueBook(Book book) {
    if (book.isAvailable) {
      setState(() {
        book.isAvailable = false;
        issuedBooks.add(book);
        totalFee += book.borrowingFee;
      });
    }
  }

  void returnBook(Book book) {
    if (!book.isAvailable) {
      setState(() {
        book.isAvailable = true;
        issuedBooks.remove(book);
        totalFee -= book.borrowingFee;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Issue Books"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              itemCount: bookList.length,
              itemBuilder: (context, index) {

                Book book = bookList[index];

                return BookCard(
                  book: book,

                  trailing: Row(
                    children: [

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => returnBook(book),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          child: const Text("Return"),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => issueBook(book),
                          child: const Text("Issue"),
                        ),
                      ),

                    ],
                  ),
                );
              },
            ),
          ),

          Card(
            margin: const EdgeInsets.all(15),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [

                  Text(
                    "Books Issued : ${issuedBooks.length}",
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Total Borrowing Fee : ₹${totalFee.toStringAsFixed(0)}",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          "/receipt",
                          arguments: totalFee,
                        );
                      },
                      icon: const Icon(Icons.receipt),
                      label: const Text("Generate Receipt"),
                    ),
                  )

                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}