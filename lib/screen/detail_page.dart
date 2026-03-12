import 'package:flutter/material.dart';
import 'package:kuis/models/game_data.dart';
import 'package:kuis/screen/home_page.dart';

class DetailPage extends StatefulWidget {
  final GameStore game;
  final String username;

  const DetailPage({super.key, required this.game, required this.username});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Game Details'),
        titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        backgroundColor: Colors.lightBlue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    widget.game.imageUrls[0],
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 5),

              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    widget.game.imageUrls[1],
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 5),

              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    widget.game.imageUrls[2],
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                (widget.game.name),
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                (widget.game.price),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Released in ${widget.game.releaseDate}',
                style: const TextStyle(fontSize: 20),
              ),

              const SizedBox(height: 5),

              Text(widget.game.about, style: const TextStyle(fontSize: 18)),

              const SizedBox(height: 20),

              Text(
                'Tags: ${widget.game.tags.join(', ')}',
                style: const TextStyle(fontSize: 17),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 28),
                  const SizedBox(width: 4),
                  Text(
                    (widget.game.reviewAverage),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              Center(
                child: Text(
                  '${widget.game.reviewCount} People rated this game',
                  style: const TextStyle(fontSize: 19),
                ),
              ),
              // const Divider(height: 200),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '"${widget.game.name}" Berhasil di download!"',
                        ),
                        backgroundColor: Colors.lightBlue,
                        duration: Duration(seconds: 2),
                      ),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePage(username: widget.username),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                    foregroundColor: Colors.white,
                    padding: const  EdgeInsets.symmetric(
                      horizontal: 140,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: const Text('Beli aja deh'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
