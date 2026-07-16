import 'package:flutter/material.dart';

import 'Section_B/BookClass.dart';
import 'Section_B/LibraryHomeScreen.dart';
import 'Section_B/LibraryScreen.dart';
import 'Section_B/SlipGenerator.dart';
import 'home_screen.dart';
import 'issue_screen.dart';
import 'member_receipt_screen.dart';

void main() {
  runApp(const LibraTrack());
}

class LibraTrack extends StatelessWidget {
  const LibraTrack({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "LibraTrack",

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),

        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
        ),

        cardTheme: const CardThemeData(
          elevation: 5,
        ),
      ),

      initialRoute: "/",

      routes: {
        "/": (context) => const HomeScreen(),
        "/issue": (context) => const IssueScreen(),
        "/receipt": (context) => const MemberReceiptScreen(),
      },
    );
  }
}