import 'package:flutter/material.dart';
import 'book.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final Widget? trailing;

  const BookCard({
    super.key,
    required this.book,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 10,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.green.shade100,
              child: const Icon(
                Icons.menu_book,
                color: Colors.green,
                size: 30,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Borrowing Fee : ₹${book.borrowingFee.toStringAsFixed(0)}",
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Icon(
                        book.isAvailable
                            ? Icons.check_circle
                            : Icons.cancel,
                        color: book.isAvailable
                            ? Colors.green
                            : Colors.red,
                        size: 18,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        book.isAvailable
                            ? "Available"
                            : "Issued",
                        style: TextStyle(
                          color: book.isAvailable
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  if (trailing != null) ...[
                    const SizedBox(height: 15),
                    trailing!,
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}