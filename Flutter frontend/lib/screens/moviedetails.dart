import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:movieproject/screens/theatredetails.dart';

class MovieScreen extends StatefulWidget {
  final int movieID;

  const MovieScreen({super.key, required this.movieID});

  @override
  State<MovieScreen> createState() => _MovieScreenState();
}

class _MovieScreenState extends State<MovieScreen> {
  bool isLoading = true;
  Map<String, dynamic>? movie;
  List<dynamic> theatres = [];

  @override
  void initState() {
    super.initState();
    fetchMovieDetails();
  }

  Future<void> fetchMovieDetails() async {
    try {
      final movieUrl =
          'http://localhost:5208/getmovie?movieID=${widget.movieID}';
      final theatreUrl =
          'http://localhost:5208/Theatre/Get_theatre_list?movieid=${widget.movieID}';

      final movieRes = await http.get(Uri.parse(movieUrl));
      final theatreRes = await http.get(Uri.parse(theatreUrl));

      if (movieRes.statusCode == 200) {
        movie = json.decode(movieRes.body);
      }
      if (theatreRes.statusCode == 200) {
        theatres = json.decode(theatreRes.body);
      }

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Details"),
        backgroundColor: Colors.teal,
      ),
      body: isLoading
    ? const Center(child: CircularProgressIndicator())
    : movie == null
        ? const Center(child: Text("Movie not found"))
        : Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Row with details on left, image on right
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Movie details
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            movie!['title'] ?? '',
                            style: const TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          Text("Description: ${movie!['descrip'] ?? ''}"),
                          const SizedBox(height: 10),
                          Text("Show Date: ${movie!['showdate'] ?? ''}"),
                          const SizedBox(height: 10),
                          Text("Location: ${movie!['location'] ?? ''}"),
                        ],
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Movie image
                    Expanded(
                      flex: 1,
                      child: movie!['imageUrl'] != null &&
                              movie!['imageUrl'].toString().isNotEmpty
                          ? Image.network(
                              movie!['imageUrl'],
                              height: 150,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              height: 150,
                              color: Colors.grey[300],
                              child: const Center(child: Text("No Image")),
                            ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  "Theatres:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: theatres.length,
                    itemBuilder: (context, index) {
                      return Card(
                        child: ListTile(
                          title: Text(theatres[index]['ttitle'] ?? ''),
                          subtitle: Text(theatres[index]['tdescrip'] ?? ''),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TheatreScreen(
                                  theatreID: theatres[index]['theatreid'],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
    );
  }
}

