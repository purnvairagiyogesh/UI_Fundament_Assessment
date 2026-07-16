import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class IssuedBooksScreen extends StatefulWidget {
  const IssuedBooksScreen({super.key});

  @override
  State<IssuedBooksScreen> createState() => _IssuedBooksScreenState();
}

class _IssuedBooksScreenState extends State<IssuedBooksScreen> {
  List<Map<String, dynamic>> issuedBooks = [
    {
      "title": "Atomic Habits",
      "member": "Yogesh",
      "fee": 50.0,
    },
    {
      "title": "Harry Potter",
      "member": "Rahul",
      "fee": 40.0,
    },
    {
      "title": "Rich Dad Poor Dad",
      "member": "Priya",
      "fee": 60.0,
    },
  ];

  String status = "";

  double getTotalFee() {
    double total = 0;

    for (var book in issuedBooks) {
      total += book["fee"];
    }

    return total;
  }

  void returnAllBooks() {
    setState(() {
      issuedBooks.clear();
      status = "All Books Returned ›";
    });
    Fluttertoast.showToast(
      msg: "All books returned successfully!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.green,
      textColor: Colors.white,
      fontSize: 16,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Issued Books"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Expanded(
              child: issuedBooks.isEmpty
                  ? const Center(
                child: Text(
                  "No books currently issued",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
                  : ListView.builder(
                itemCount: issuedBooks.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const Icon(
                        Icons.menu_book,
                        color: Colors.green,
                      ),
                      title: Text(issuedBooks[index]["title"]),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Member: ${issuedBooks[index]["member"]}",
                          ),
                          Text(
                            "Borrowing Fee: ₹${issuedBooks[index]["fee"]}",
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Total Borrowing Fees: ₹${getTotalFee()}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              status,
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 15),

            const SizedBox(height: 15),

            issuedBooks.isEmpty
                ? SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => IssuedBooksScreen()));
                },
                icon: const Icon(Icons.home),
                label: const Text("Go to Home Screen"),
              ),
            )
                : SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: returnAllBooks,
                child: const Text("Return All Books"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}