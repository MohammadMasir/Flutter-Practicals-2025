import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: ListileClass()));
}

class ListileClass extends StatelessWidget {
  const ListileClass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("ListTile Page")),body: Column(
      children: [
        ListTile(
          leading: Icon(Icons.person),
          title: Text("Name"),
          subtitle: Text("Prashant"),tileColor: Colors.blue,
          
        ),ListTile(
          leading: Icon(Icons.person),
          title: Text("Name"),
          subtitle: Text("Shivam"),
        ),ListTile(
          leading: Icon(Icons.person),
          title: Text("Name"),
          subtitle: Text("Yadnyesh"),
        )
      ],
    ),);
  }
}
