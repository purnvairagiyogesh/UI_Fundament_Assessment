class Book {
  String title;
  double borrowingFee;
  bool isAvailable;

  Book({
    required this.title,
    required this.borrowingFee,
    required this.isAvailable,
  });
}

// List of books used throughout the app
List<Book> bookList = [
  Book(
    title: "Atomic Habits",
    borrowingFee: 50,
    isAvailable: true,
  ),
  Book(
    title: "Rich Dad Poor Dad",
    borrowingFee: 60,
    isAvailable: true,
  ),
  Book(
    title: "Harry Potter",
    borrowingFee: 40,
    isAvailable: true,
  ),
];