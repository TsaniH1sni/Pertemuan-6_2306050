import 'package:flutter/material.dart';
import 'home.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

@override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home:LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget{
  const LoginPage({super.key});

  @override

  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey <FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  void login() {
    if(_formKey.currentState!.validate()){
      String username = usernameController.text;
      String password = usernameController.text;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomePage(username: username)),
    );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Berhasil: $username $password")));
    }
  }

@override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar: AppBar(title: const Text("Form Login",
      style: TextStyle(
        color: Color.fromARGB(214, 255, 255, 255),
        fontSize: 20,
        fontWeight: .bold
      ),
      ),
      backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: "username",
                  border: OutlineInputBorder()
                ),
                controller: usernameController,
                validator: (value) {
                  if (value == null || value.isEmpty){
                    return "user name tidak boleh kosong";
                  }
                  else if(value.length < 4){
                  return "username minimal 4 huruf";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16.0,),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "password",
                  border: OutlineInputBorder()
                ),
                controller: passwordController,
                validator: (value) {
                  if (value == null || value.isEmpty){
                    return "password tidak boleh kosong";
                  }
                  else if(value.length < 4){
                    return "password minimal 4 huruf";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16,),
              ElevatedButton(
                onPressed: login,
                child: Text("masuk"),
              )
            ],
          ),
        ),
      ),
    );
  }

 

  

}