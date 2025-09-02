import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: ListviewBuilderClass()));
}

class ListviewBuilderClass extends StatelessWidget {
  final names = [
    'ABC',
    'XYZ',
    'AKME',
    'efgfw',
    'ABC',
    'XYZ',
    'AKME',
    'efgfw',
    'ABC',
    'XYZ',
  ];
  final sub = [
    "ksdfbksjd",
    'gwsfs',
    'segfs',
    'ABC',
    'XYZ',
    'AKME',
    'efgfw',
    'ABC',
    'XYZ',
    'AKME',
  ];

  ListviewBuilderClass({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ListTile Page")),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text(names[index]), // Also try adding Hard coded text.
              subtitle: Text(sub[index]), // Also try adding Hard coded text.,
              trailing: Icon(Icons.access_alarm),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('You clicked on ${names[index]}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
