import 'package:flutter/material.dart';
import 'package:my_storage/screens/forms/FromDocumentScreen.dart';
import 'package:my_storage/screens/HomeScreen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: "/home",
      routes: {
        "/home": (context) => const Homescreen(),
        "/form": (context) => const FromDocumentScreen(),
      },
    );
  }
}