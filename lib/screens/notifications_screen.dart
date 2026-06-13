import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.check, color: Colors.white),
            ),
            title: Text('Application Approved'),
            subtitle: Text('Your application to Greenwood High was approved.'),
            trailing: Text('2h ago', style: TextStyle(color: Colors.grey)),
          ),
          Divider(),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.orangeAccent,
              child: Icon(Icons.school, color: Colors.white),
            ),
            title: Text('New School Added'),
            subtitle: Text('A new school in your area has been added.'),
            trailing: Text('1d ago', style: TextStyle(color: Colors.grey)),
          ),
          Divider(),
        ],
      ),
    );
  }
}
