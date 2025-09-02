import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ScreenOne());
  }
}

class ScreenOne extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Context Menu Example"),),
      body: Center(
        child: GestureDetector(
          onLongPress: () {
            showMenu(
              position: RelativeRect.fromLTRB(200, 200, 0, 0),
              context: context,
              items: [
                PopupMenuItem(value: 'edit', child: Text("Edit")),
                PopupMenuItem(value: 'delete', child: Text("Delete")),
                PopupMenuItem(value: 'share', child: Text("Share")),
              ],
            ).then((value) {
              if (value != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(value)));
              }
            });
          },
          child: Container(child: Image.asset('assets/images/cat.jpg')),
        ),
      ),
    );
  }
}
