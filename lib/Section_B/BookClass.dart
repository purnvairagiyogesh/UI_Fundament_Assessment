import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class book {
  int bookId = 0;
  String title = "";
  bool isAvailable = true;

  book({required this.bookId, required this.title, required this.isAvailable});
}

List<book> books = [
  book(bookId: 1, title: "Book 1", isAvailable: true),
  book(bookId: 2, title: "Book 2", isAvailable: true),
  book(bookId: 3, title: "Book 3", isAvailable: true),
  book(bookId: 4, title: "Book 4", isAvailable: true),
  book(bookId: 5, title: "Book 5", isAvailable: true),
  book(bookId: 6, title: "Book 6", isAvailable: true),
  book(bookId: 7, title: "Book 7", isAvailable: true),
  book(bookId: 8, title: "Book 8", isAvailable: true),
  book(bookId: 9, title: "Book 9", isAvailable: true),
  book(bookId: 10, title: "Book 10", isAvailable: true),
];

class BookScreen extends StatefulWidget {
  const BookScreen({super.key});

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {

  bool searchIsavailabe = false;

  late Map<int, String> bookMap;

  @override
  void initState() {
    for (book obj in books) {
      bookMap[obj.bookId] = obj.title;
    }
  }

  TextEditingController idController = TextEditingController();
  var result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold
      (
      appBar: AppBar(title: Text(" Library Books"), centerTitle: true,
        actions: [
          TextButton(onPressed: () {
            setState(() {
              searchIsavailabe = !searchIsavailabe;
              if (searchIsavailabe) {
                showSearchbar();
            }
            });
          }, child: Icon(Icons.search))
        ],),
      body: Column
        (
        children:
        [
          Expanded
            (
              child: ListView.builder(
                  itemCount: books.length,
                  itemBuilder: (context, index) {
                    book obj = books[index];

                    return obj.isAvailable ?
                    Card
                      (
                      child: ListTile
                        (
                        leading: Icon(Icons.menu_book),
                        title: Text(obj.title),
                        subtitle: Text("Book Id : ${obj.bookId}"),),
                    )
                        :
                    Text("Something went wrong!");
                  }
              )
          ),


        ],
      ),

    );
  }

  void showSearchbar()
  {
    Column(
      children:
      [
      TextField(
        controller: idController,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
        labelText: "Enter Book ID",
        ),
      ),

        SizedBox(height: 10,),
        ElevatedButton(
          onPressed: () {
            int? id = int.tryParse(idController.text);

            setState(() {
              if (id != null && bookMap.containsKey(id)) {
                result = "Book Title: ${bookMap[id]}";
              } else {
                result = "Book not found!";
              }
            });
          },
          child: const Text("Search"),
        ),
      ],
    );
  }
}
