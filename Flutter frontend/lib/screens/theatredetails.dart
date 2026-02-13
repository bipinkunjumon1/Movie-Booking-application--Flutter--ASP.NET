import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class TheatreScreen extends StatefulWidget {
  final int theatreID;

  const TheatreScreen({super.key, required this.theatreID});

  @override
  State<TheatreScreen> createState() => _TheatreScreenState();
}

class _TheatreScreenState extends State<TheatreScreen> {
  bool isLoading = true;
  Map<String, dynamic>? theatre;
  late int userID;

  @override
  void initState() {
    super.initState();
    _loadUserID(); // Load userID from SharedPreferences
    fetchTheatreDetails();
  }

  Future<void> _loadUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userID = prefs.getInt('userID') ?? 0; // Default to 0 if not found
    });
  }

  Future<void> fetchTheatreDetails() async {
    try {
      final url =
          'http://localhost:5208/Theatre/gettheatre?theatreID=${widget.theatreID}';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          theatre = data;
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load theatre details');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  Future<void> bookMovie() async {
    if (theatre == null || userID == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cannot book: Theatre or user ID missing")),
      );
      return;
    }

    try {
      final bookingUrl =
          'http://localhost:5208/Book?Title=${Uri.encodeComponent(theatre!['ttitle'])}'
          '&TDescrip=${Uri.encodeComponent(theatre!['tdescrip'])}'
          '&UserID=$userID&bookid=5&movieid=${theatre!['movieid']}';

      final response = await http.post(Uri.parse(bookingUrl));

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Booked successfully")),
        );
        Navigator.pushNamed(context, '/dashscreen');
        
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to book: ${response.body}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Theatre Details"),
        backgroundColor: Colors.teal,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : theatre == null
              ? const Center(child: Text("No theatre found"))
              : Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          theatre!['ttitle'] ?? '',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          theatre!['tdescrip'] ?? '',
                          style: const TextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: bookMovie,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 30, vertical: 15),
                            textStyle: const TextStyle(fontSize: 18),
                          ),
                          child: const Text("Book"),
                        ),
                      ],
                    ),
                  ),
                ),
    );
  }
}