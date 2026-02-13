import 'package:flutter/material.dart';
import 'package:movieproject/screens/bookingdetails.dart';
import 'package:movieproject/screens/dashscreen.dart';
import 'package:movieproject/screens/login.dart';
import 'package:movieproject/screens/moviedetails.dart';
import 'package:movieproject/screens/register.dart';
import 'package:movieproject/screens/theatredetails.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // remove debug banner
      title: 'Movie App',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home:LoginScreen(),
      routes: {
       
        '/register':(context)=> RegisterScreen(),
        '/login':(context)=> LoginScreen(),
        '/dashscreen':(context)=> Dashscreen(),
        '/moviescreen':(context)=> MovieScreen(movieID: 0),
        '/theatrescreen':(context)=> TheatreScreen(theatreID:0),
        '/bookingscreen':(context)=> BookingScreen(),
        
           },
    );
  }
}
