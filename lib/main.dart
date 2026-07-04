import 'package:contact_app/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Contacts());
}

class Contacts extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {HomeScreen.routName: (context) => HomeScreen()},
      initialRoute: HomeScreen.routName,
    );
  }
}
