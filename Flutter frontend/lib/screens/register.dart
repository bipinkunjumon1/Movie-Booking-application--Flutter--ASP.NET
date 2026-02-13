import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
final TextEditingController usernamecontrol=TextEditingController();
final TextEditingController Emailcontrol= TextEditingController();
final TextEditingController Passwordcontrol= TextEditingController();


   
  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 11, 171, 224),
        foregroundColor: const Color.fromARGB(255, 232, 7, 7),
        centerTitle: true,
        title: Text(
          "Welcome to Registration Page",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: SizedBox(
              width: 300, // Reduce width of text fields and button
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                    Text(
                        'Please Enter the Details',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w300
                        ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                        controller: usernamecontrol,
                        decoration: InputDecoration(
                            labelText: "Username",
                            border: OutlineInputBorder()
                        ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                        controller: Emailcontrol,
                        decoration: InputDecoration(
                            labelText: 'Email ID',
                            border: OutlineInputBorder()

                        ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                        
                        decoration: InputDecoration(
                            labelText: "Password",
                            border: OutlineInputBorder()
                        ),
                        obscureText: true,
                        controller: Passwordcontrol,
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                        onPressed:() {
                            registerUser();
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 128, 186, 20),
                        foregroundColor: const Color.fromARGB(217, 255, 255, 255),
                        padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 20,
                        ),
                    ),
                    child: Text('Register'),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

  }
  Future<void> registerUser() async{

    String username= usernamecontrol.text.trim();
    String Email=Emailcontrol.text.trim();
    String Password= Passwordcontrol.text.trim();

    if (username.isEmpty || Email.isEmpty|| Password.isEmpty){
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Please fill all the fields')),

        );
        return;
    }

    print("===========>2");
    String url='http://localhost:5208/api/Auth/register?username=$username&emailID=$Email&password=$Password';

    print("url: $url");
    final response= await http.post(Uri.parse(url),
    headers: {
        'Content-Type': 'Text/plain',

    }
    );
    print("Response body: ${response.body}");
    if(response.statusCode==200){
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Registration Sucessful')),

        );
        Navigator.pushReplacementNamed(context, '/login');
    }
    else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar
        (content: Text('Registration Failed')),
        );
    }
  
  }
  
    // Proceed with registration logic
}
