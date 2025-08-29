import 'package:firebase_practice/airbnb_provider.dart';
import 'package:firebase_practice/core/enum.dart';
import 'package:firebase_practice/home_page.dart';
import 'package:firebase_practice/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: SafeArea(
            child: Consumer<AribnbProvider>(
              builder: (_, provider, child) {
                if (provider.status == StatusUtils.loading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (provider.status == StatusUtils.sucess) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Login Sucessful"),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.green,
                    ));
                    Navigator.push(
                        context, MaterialPageRoute(builder: (_) => HomePage()));
                    provider.reset();
                  });
                }
                if (provider.status == StatusUtils.error) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(
                        "Invalid Email or Password",
                      ),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Color.fromARGB(255, 217, 98, 89),
                    ));
                  });
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      "https://cdn.freebiesupply.com/logos/large/2x/airbnb-2-logo-png-transparent.png",
                      height: 100,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Text(
                        "Welcome to Airbnb",
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(
                      "Email",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    CustomTextFormField(
                      hintText: "Enter your Email",
                      hintStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(Icons.email_outlined),
                      controller: provider.emailController,
                    ),
                    Text(
                      "Password",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    CustomTextFormField(
                      hintText: "Enter your Password",
                      hintStyle: TextStyle(color: Colors.grey),
                      suffixIcon: Icon(Icons.visibility),
                      obscureText: true,
                      controller: provider.passwordController,
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            shape: BeveledRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 2,
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            minimumSize:
                                Size(MediaQuery.sizeOf(context).width, 40)),
                        onPressed: () {
                          provider.login();
                        },
                        child: Text("Continue")),
                    SizedBox(
                      height: 16,
                    ),
                    Row(
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => SignupPage()));
                          },
                          child: Text(
                            "Sign up",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.red),
                          ),
                        )
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class CustomTextFormField extends StatelessWidget {
  String? hintText;
  Widget? prefixIcon;
  Widget? suffixIcon;
  TextStyle? hintStyle;
  TextEditingController? controller;
  bool obscureText;
  CustomTextFormField({
    super.key,
    this.hintText,
    this.hintStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
          border: OutlineInputBorder(),
          hintText: hintText,
          hintStyle: hintStyle,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon),
      controller: controller,
      obscureText: obscureText,
    );
  }
}
