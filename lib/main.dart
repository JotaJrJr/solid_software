import 'package:flutter/material.dart';
import 'package:solid_software/home/home_page.dart';
import 'package:solid_software/home/home_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Solid Software Tests',
      home: HomePage(viewModel: HomeViewModel()),
    );
  }
}