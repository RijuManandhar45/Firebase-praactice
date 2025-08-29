import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_practice/airbnb_provider.dart';
import 'package:firebase_practice/firebase_options.dart';
import 'package:firebase_practice/home_page.dart';
import 'package:firebase_practice/login_page.dart';
import 'package:firebase_practice/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AribnbProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SignupPage(),
      ),
    );
  }
}
