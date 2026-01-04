import 'package:flutter/material.dart';
import 'package:library_app/screens/home_page.dart';

void main() {
  runApp(LibraryApp());
}
class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}
