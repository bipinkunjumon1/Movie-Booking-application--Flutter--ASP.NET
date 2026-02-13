import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:movieproject/screens/bookingdetails.dart';
import 'package:movieproject/screens/moviedetails.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Dashscreen extends StatefulWidget {
  const Dashscreen({super.key});

  @override
  State<Dashscreen> createState() => DashscreenState();
}

class DashscreenState extends State<Dashscreen> {
  List<Map<String, dynamic>> movies=[];
  late int userID;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  backgroundColor: const Color.fromARGB(255, 79, 166, 175),
  title: const Text(
    "MOVIES",
    style: TextStyle(
      fontWeight: FontWeight.bold, fontSize: 25
    ),
  ),
  actions: [
    Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookingScreen(), // <-- Replace with your booking details screen widget
            ),
          );
        },
        child: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    ),
  ],
),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors:[ Color.fromARGB(255, 209, 176, 78),Color.fromARGB(66, 220, 16, 16)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context,index){
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 5,
                child: ListTile(
                  contentPadding: EdgeInsets.all(16.0),
                  title: Text(
                    movies[index]['title'],
                    style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    onTap: () {
                          

                              Navigator.push(
                               context,
                                MaterialPageRoute(
                                  builder: (context) => MovieScreen(movieID: movies[index]['id']),
    ),
  );
},
                ),
            );
          },

        ),
        ),
      ),
    );

  }
  Future <void> fetchmovies() async{
    SharedPreferences prefs= await SharedPreferences.getInstance();
      userID= prefs.getInt('userID') ??0 ;
      String url ='http://localhost:5208/get_list_of_movies?userID=$userID';
      final Response = await http.get(
        Uri.parse(url),
      );
      if (Response.statusCode==200)
      {
        List<dynamic> data = json.decode(Response.body);
        print(data);
        setState(() {
          movies= data.map((task)
          {
            return{
              'id': task['movieid'],
              'title' : task['title']?.toString()??'',
                 
            };
          }).toList();
          print(movies);
        });
      }
      else{

            print('Error');

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("failed to load data"))
            );
           }
          }
        void initState(){
          super.initState();
          print("hi");
          fetchmovies();
        }
  }

