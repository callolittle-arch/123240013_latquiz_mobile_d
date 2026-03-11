import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final Map<String, String> game;

  DetailPage({required this.game});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool liked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.game["title"]!)),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.game["title"]!,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 15),

            Text("Genre : ${widget.game["genre"]}"),
            Text("Developer : ${widget.game["developer"]}"),

            SizedBox(height: 15),

            Text(widget.game["description"]!),

            SizedBox(height: 30),

            Row(
              children: [
                IconButton(
                  icon: Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                    size: 30,
                  ),
                  onPressed: () {
                    setState(() {
                      liked = !liked;
                    });
                  },
                ),

                Text("Like Game"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
