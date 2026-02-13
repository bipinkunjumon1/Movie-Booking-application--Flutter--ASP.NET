import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController emailIDcontrol= TextEditingController();
  final TextEditingController Passwordcontrol= TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 244, 185, 7),
        foregroundColor: const Color.fromARGB(255, 226, 11, 11),
        centerTitle: true,
        title: Text(
          "Welcome to Login",
          style: TextStyle(
            fontWeight: FontWeight.bold,

          ),
        ),
      
      
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding:EdgeInsets.all(20),
            child: SizedBox(
              width: 300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,

                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Email ID",
                      border: OutlineInputBorder()
                    ),
                    controller: emailIDcontrol,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(),
                    ),
                    controller: Passwordcontrol,
                    
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: (){
                      loginuser() ;
                  }, 
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 4, 254, 58),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                    child: Text("Login"),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextButton(onPressed: ()
                  {
                    Navigator.pushNamed(context, '/register');
                  },
                  child: Text('Dont you have Account, Register Here'),
                  )

                 
                ],
              ),
            ),

          ),
        ),
      ),
    );
  }

  Future <void> loginuser() async{

    String emailID= emailIDcontrol.text.trim();
    String Password= Passwordcontrol.text.trim();

  if (emailID.isEmpty || Password.isEmpty){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(
        'Plaese Fill All the Fields')),

    );
    return;
  }

    String url='http://localhost:5208/api/Auth/login?emailID=$emailID&password=$Password';

    print('url: $url');
     final response= await http.post(Uri.parse(url),
     );
     if (response.body.isNotEmpty) {
        Map<String, dynamic> responseData = json.decode(response.body);

      print("heloo");
        int userID = responseData['userID'] ?? 0;
      String username= responseData['username'] ?? '';

      if (userID==0|| username.isEmpty){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(
          'Login Failed!!'
        )),
        );
        return;
      }

      SharedPreferences prefs= await SharedPreferences.getInstance();
      await prefs.setInt('userID', userID);
      await prefs.setString('username', username);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login sucessful')
        ),
      );
      Navigator.pushReplacementNamed(context, '/dashscreen');
     }

  }
}