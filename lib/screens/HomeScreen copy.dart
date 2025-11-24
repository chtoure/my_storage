import 'package:flutter/material.dart';
import 'package:my_storage/screens/ListViewDoc.dart';
import 'package:my_storage/screens/forms/FromDocumentScreen.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Home"),
      ),
      body:  const Column(
        
        children: [
           Text("Home Page"),
           //ListViewDoc()    
        ],
      ) ,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, "/form");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}