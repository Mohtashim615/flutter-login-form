import 'package:flutter/material.dart';
import 'dashboard.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  bool _isObscure = true;

  final GlobalKey<FormState> _globalKey = GlobalKey();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  void _signIn(BuildContext context) {
    if (_globalKey.currentState!.validate()) {
      final usernameEntered = _username.text.trim();
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => Dashboard(username: usernameEntered),
        ),
      );
    }
  }

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _validateUsername(String? value) {
    return value!.isEmpty ? 'Username is Invalid' : null;
  }

  String? _validatePassword(String? value) {
    return value!.isEmpty ? 'Password is Invalid' : null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange.shade700,
        centerTitle: true,
        title: Text(
          'Log In',
          style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(width: double.infinity, height: 20.0),
              CircleAvatar(
                backgroundImage: AssetImage('resources/images/PP.png'),
                radius: 50,
              ),
              SizedBox(width: double.infinity, height: 15.0),
            
              SizedBox(width: double.infinity, height: 15.0),
              Form(
                key: _globalKey,
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(15.0),
                      child: TextFormField(
                        controller: _username,
                        validator: (value) => _validateUsername(value),
                        decoration: InputDecoration(
                          labelText: 'Username',
                          hintText: 'Enter Username',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(15.0),
                      child: TextFormField(
                        controller: _password,
                        validator: (value) => _validatePassword(value),
                        obscureText: _isObscure,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          hintText: 'Enter Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isObscure ? Icons.visibility : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                _isObscure = !_isObscure;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: double.infinity, height: 15.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => _signIn(context),
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        Colors.orange.shade700,
                      ),
                      
                      
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                    child: Text(
                      'Log In',
                       style: TextStyle(color: Colors.black, fontSize: 16.0, fontWeight: FontWeight.bold),
                      ),
                  ),
                  SizedBox(width: 25, height: 15.0),
                  ElevatedButton(
                    onPressed: () {},
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        Colors.orange.shade700,
                      ),
                      
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      
                    ),
                    child: Text(
                      'Sign Up',
                      style: TextStyle(color: Colors.black, fontSize: 16.0, fontWeight: FontWeight.bold),
                      ),
                  ),
                ],
              ),
              SizedBox(width: double.infinity, height: 10.0),
              TextButton(onPressed: () {}, child: Text(
                'Forget Password',
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold))),
            ],
          ),
        ),
      ),
    );
  }
}