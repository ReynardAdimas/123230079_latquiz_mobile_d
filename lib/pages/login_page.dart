import 'package:flutter/material.dart';
import 'package:lat_kuis/pages/list_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isPasswordHidden = true;
  final TextEditingController _username = TextEditingController(); 
  final TextEditingController _password = TextEditingController(); 

  void loginButton() {
    String usn = _username.text; 
    String pwd = _password.text;
    if(usn == "dimas" && pwd == "079")
    {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Berhasil Login"),
          backgroundColor: Colors.green,
        )
      ); 
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ListPage(username: usn,)));
    }
    else
    {
      if(usn == "" || pwd == "")
      {
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Username atau Password harus diisi"),
          backgroundColor: Colors.red,
        )
      );
      }
      else 
      {
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Username atau Password salah"),
          backgroundColor: Colors.red,
        )
      );
      _username.clear(); 
      _password.clear();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50, 
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            Text("Hello", style: TextStyle(fontSize:30, fontWeight: FontWeight.bold ),), 
            Text("Welcome to the app"),
            SizedBox(height: 10,),
            TextField(
              controller: _username,
              decoration: InputDecoration(
                label: Text("Username", style: TextStyle(fontSize: 15),), 
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 10
                )
              ),
            ),
            SizedBox(height: 10,), 
            TextField(
              controller: _password,
              obscureText: _isPasswordHidden,
              decoration: InputDecoration(
                label: Text("Password"), 
                border: OutlineInputBorder(), 
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8, 
                  horizontal: 10
                ), 
                suffixIcon: IconButton(
                  onPressed: (){
                    setState(() {
                      _isPasswordHidden = !_isPasswordHidden;
                    });
                  }, 
                  icon: Icon(
                    _isPasswordHidden ? Icons.visibility_off : Icons.visibility
                  )
                )
              ),
            ), 
            SizedBox(height: 10,),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loginButton,
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blue)
                ), 
                child: Text("Login", style: TextStyle(color: Colors.white),)
              ),
            )
          ],
        ),
      ),
    );
  }
}