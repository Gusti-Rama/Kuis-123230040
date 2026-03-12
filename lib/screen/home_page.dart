import 'package:flutter/material.dart';
import 'package:kuis/models/game_data.dart';
import 'package:kuis/screen/profile_page.dart';
import 'package:kuis/screen/login_page.dart';
import 'package:kuis/screen/detail_page.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.black,
        title: Text('Welcome Page'),
        titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.person, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(username: widget.username),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.logout, color: Colors.red),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Welcome, ${widget.username}!',
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: gameList.length,
              itemBuilder: (context, index) {
                final game = gameList[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                  elevation: 3,
                  child: ListTile(
                    title: Text(game.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(game.price),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 18),
                            SizedBox(width: 3),
                            Text(game.reviewAverage),
                          ],
                        ),
                      ],
                    ),
                    leading: SizedBox(
                      width: 120,
                      height: 200,
                      child: Image.network(
                        game.imageUrls[0],
                        fit: BoxFit.cover,
                      ),
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        game.isSaved ? Icons.thumb_up : Icons.thumb_up_outlined,
                        color: game.isSaved ? Colors.lightBlue : null,
                      ),
                      onPressed: () {
                        setState(() {
                          game.isSaved = !game.isSaved;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              game.isSaved
                                  ? '"${game.name}" Berhasil Disukai!'
                                  : '"${game.name}" Gajadi Disukai',
                            ),
                            backgroundColor: Colors.lightBlue,
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPage(game: game, username: widget.username),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
