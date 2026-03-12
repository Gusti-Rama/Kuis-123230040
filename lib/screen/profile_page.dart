import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String username;
  const ProfilePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(username, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            Text("Nama: Gusti Rama "),
            Text("NIM: 123230040"),
            Text("Hobi: Tidur")
          ],
        ),
      ),
    );
  }
}