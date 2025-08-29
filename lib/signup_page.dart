import 'package:firebase_practice/airbnb_provider.dart';
import 'package:firebase_practice/core/enum.dart';
import 'package:firebase_practice/home_page.dart';
import 'package:firebase_practice/login_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    final provider = context.read<AribnbProvider>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.addListener(() {
        if (provider.status == StatusUtils.sucess) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Signup Sucessful!"),
          ));
          Navigator.push(
              context, MaterialPageRoute(builder: (_) => HomePage()));
        }
        if (provider.status == StatusUtils.error) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text("Invalid")));
        }
      });
    });
    super.initState();
  }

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

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      "https://cdn.freebiesupply.com/logos/large/2x/airbnb-2-logo-png-transparent.png",
                      height: 100,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      child: Text(
                        "Create your account",
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(
                      "Full Name",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    CustomTextFormField(
                      hintText: "Enter your name",
                      hintStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(Icons.person),
                      controller: provider.nameController,
                    ),
                    Text(
                      "Email",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    CustomTextFormField(
                      hintText: "Enter your email",
                      hintStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(Icons.email_outlined),
                      controller: emailController,
                    ),
                    Text(
                      "Password",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    CustomTextFormField(
                      hintText: "Enter your password",
                      hintStyle: TextStyle(color: Colors.grey),
                      suffixIcon: Icon(Icons.visibility),
                      obscureText: true,
                      controller: passwordController,
                    ),
                    Text(
                      "Confirm Password",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    CustomTextFormField(
                      hintText: "Re-enter your password",
                      hintStyle: TextStyle(color: Colors.grey),
                      suffixIcon: Icon(Icons.visibility),
                      obscureText: true,
                      controller: provider.confirmPasswordController,
                    ),
                    SizedBox(height: 16),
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
                          provider.signup(
                              emailController.text, passwordController.text);
                        },
                        child: Text("Sign up")),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Text(
                          "Already have an account?",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 8),
                        InkWell(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (_) => LoginPage()));
                          },
                          child: Text(
                            "Login",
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: hintText,
            hintStyle: hintStyle,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon),
        controller: controller,
        obscureText: obscureText,
      ),
    );
  }
}
