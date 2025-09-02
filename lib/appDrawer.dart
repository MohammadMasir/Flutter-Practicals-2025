import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: DemoScreen()));
}

class InboxScreen extends StatelessWidget {
  List<Map<String, String>> inboxItems = [
    {"name": "ABC", "description": ""},
    {"name": "XYZ", "description": ""},
    {"name": "BCD", "description": ""},
    {"name": "SomeOne", "description": ""},
    {"name": "SomeOther", "description": ""},
  ];

  bool update(){
    for (int i = 0; i < inboxItems.length; i++) {
      inboxItems[i]["description"] = "Something from ${inboxItems[i]["name"]}...";
    }
    return true;
  }
  

  @override
  Widget build(BuildContext context) {
  update();
    return Scaffold(
      appBar: AppBar(title: Text("Inbox")),
      body: ListView.builder(
        itemCount: inboxItems.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text("${inboxItems[index]["name"]}"), // Also try adding Hard coded text.
              subtitle: Text("${inboxItems[index]["description"]}"), // Also try adding Hard coded text.,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('You clicked on ${inboxItems[index]["name"]}')),
                );
              },
            ),
          );
        },
      ),

      // body: Center(
      //   child: ListView(
      //   children: [
      //     ListTile(
      //       leading: Icon(Icons.person_2_rounded),
      //       title: Text("From : ABC"),
      //       subtitle: Text("Description : ....."),
      //     ),
      //     ListTile(
      //       leading: Icon(Icons.person_2_rounded),
      //       title: Text("From : BCD"),
      //       subtitle: Text("Description : ....."),
      //     ),
      //     ListTile(
      //       leading: Icon(Icons.person_2_rounded),
      //       title: Text("From : XYZ"),
      //       subtitle: Text("Description : ....."),
      //     ),
      //     ListTile(
      //       leading: Icon(Icons.person_2_rounded),
      //       title: Text("From : SomeOne"),
      //       subtitle: Text("Description : ....."),
      //     ),
      //     ListTile(
      //       leading: Icon(Icons.person_2_rounded),
      //       title: Text("From : SomeOther"),
      //       subtitle: Text("Description : ....."),
      //     )
      //   ],
      // ),
      // )
    );
  }
}

class DemoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("App Drawer Example")),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text("JohnDoe"),
              accountEmail: Text("johndoe@email.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text("JD"),
              ),
            ),
            ListTile(
              leading: Icon(Icons.inbox_rounded),
              title: Text("Inbox"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => InboxScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.send_outlined),
              title: Text("Sent"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.exit_to_app),
              title: Text("Logout"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Center(child: Text("Select any option from the Drawer")),
    );
  }
}
