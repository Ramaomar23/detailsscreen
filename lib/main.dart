import 'package:flutter/material.dart';
import 'package:project5/homepage.dart';
import 'package:project5/profile_page.dart';
import 'register_account..dart';
import 'tokoto.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "TOOK",
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        useMaterial3: false,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
      home: const Tokoto(),
    );
  }
}