import 'package:flutter/material.dart';
import 'Pages/login_page.dart';
import 'Pages/notes_list_page.dart';
import 'Pages/edit_note_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Application de Notes',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/notes': (context) => NotesListPage(),
        '/edit': (context) => EditNotePage(),
      },
    );
  }
}