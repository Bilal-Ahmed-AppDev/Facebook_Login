import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FacebookLoginUI(),
    );
  }
}

class FacebookLoginUI extends StatefulWidget {
  @override
  State<FacebookLoginUI> createState() => _FacebookLoginUIState();
}

class _FacebookLoginUIState extends State<FacebookLoginUI> {

  // Form Key
  final _formKey = GlobalKey<FormState>();

  // Controllers
  TextEditingController emailController =
  TextEditingController();

  TextEditingController passwordController =
  TextEditingController();

  // Regex
  final emailRegex = RegExp(
    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
  );

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xFF0F1A24),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),

            child: Form(
              key: _formKey,

              child: Column(
                children: [

                  // Back Button
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  SizedBox(height: 40),

                  // Facebook Logo
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blue,
                    child: Icon(
                      Icons.facebook,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 60),

                  // Email Field
                  TextFormField(
                    controller: emailController,
                    style: TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      hintText:
                      "Mobile number or email address",
                      hintStyle:
                      TextStyle(color: Colors.grey),

                      filled: true,
                      fillColor: Color(0xFF1C2B36),

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),

                    validator: (value) {

                      if (value == null ||
                          value.isEmpty) {
                        return "Email is required";
                      }

                      if (!emailRegex.hasMatch(value)) {
                        return "Enter valid email";
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: 15),

                  // Password Field
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    style: TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      hintText: "Password",
                      hintStyle:
                      TextStyle(color: Colors.grey),

                      filled: true,
                      fillColor: Color(0xFF1C2B36),

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),

                    validator: (value) {

                      if (value == null ||
                          value.isEmpty) {
                        return "Password is required";
                      }

                      if (value.length < 6) {
                        return
                          "Password must be 6 characters";
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: 20),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton(
                      onPressed: () {

                        // Validate Form
                        if (_formKey.currentState!
                            .validate()) {

                          String email =
                              emailController.text;

                          String password =
                              passwordController.text;

                          print(email);
                          print(password);

                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            SnackBar(
                              content: Text(
                                "Login Successful",
                              ),
                            ),
                          );
                        }
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(30),
                        ),
                      ),

                      child: Text(
                        "Log In",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // Forgotten Password
                  TextButton(
                    onPressed: () {},

                    child: Text(
                      "Forgotten Password?",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}