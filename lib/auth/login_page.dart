import 'package:flutter/material.dart';

import '../pages/home_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();

}

class _LoginPageState
    extends State<LoginPage> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  bool obscure = true;

  void login() {

    if (

      emailController.text
          == "faiz@gmail.com"

      &&

      passwordController.text
          == "1234567890"

    ) {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_)

          => HomePage(),

        ),

      );

    }

    else {

      ScaffoldMessenger.of(context)

          .showSnackBar(

        const SnackBar(

          content: Text(

              "Login gagal"),

        ),

      );

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey.shade200,

      body: Center(

        child: Padding(

          padding:
              const EdgeInsets.all(20),

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              const Icon(

                Icons.lock,

                size: 90,

                color: Colors.blue,

              ),

              const SizedBox(

                  height: 20),

              const Text(

                "Welcome Back",

                style: TextStyle(

                  fontSize: 34,

                  fontWeight:
                      FontWeight.bold,

                ),

              ),

              const SizedBox(

                  height: 30),

              TextField(

                controller:
                    emailController,

                decoration:

                    const InputDecoration(

                  prefixIcon:

                      Icon(Icons.email),

                  hintText:

                      "Email",

                ),

              ),

              const SizedBox(

                  height: 15),

              TextField(

                controller:
                    passwordController,

                obscureText:
                    obscure,

                decoration:

                    InputDecoration(

                  prefixIcon:

                      const Icon(

                          Icons.lock),

                  hintText:

                      "Password",

                  suffixIcon:

                      IconButton(

                    onPressed: () {

                      setState(() {

                        obscure =
                            !obscure;

                      });

                    },

                    icon: Icon(

                      obscure

                          ? Icons.visibility

                          : Icons.visibility_off,

                    ),

                  ),

                ),

              ),

              const SizedBox(

                  height: 30),

              ElevatedButton(

                onPressed: login,

                child: const Text(

                    "Login"),

              ),

              const SizedBox(

                  height: 20),

              Row(

                mainAxisAlignment:

                    MainAxisAlignment.center,

                children: [

                  const Text(

                    "Belum punya akun?",

                  ),

                  TextButton(

                    onPressed: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_)

                          => const RegisterPage(),

                        ),

                      );

                    },

                    child:

                        const Text(

                      "Register",

                    ),

                  )

                ],

              )

            ],

          ),

        ),

      ),

    );

  }
}