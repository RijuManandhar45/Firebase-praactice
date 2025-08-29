import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_practice/core/enum.dart';
import 'package:flutter/material.dart';

class AribnbProvider with ChangeNotifier {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  //uta bata data lera aauna instance rakhya
  FirebaseAuth get auth => _auth;

  String? defEmail = "riju";
  String? defPassword = "123";
  String? errorMessage;

  StatusUtils _status = StatusUtils.idle;
  StatusUtils get status => _status;

  void login() async {
    _status = StatusUtils.loading;

    notifyListeners();
    await Future.delayed(Duration(seconds: 2));
    if (emailController.text == defEmail &&
        passwordController.text == defPassword) {
      _status = StatusUtils.sucess;
    } else {
      _status = StatusUtils.error;
    }
    notifyListeners();
  }

  void signup(String email, String password) async {
    _status = StatusUtils.loading;
    notifyListeners();
    try {
      await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      _status = StatusUtils.sucess;
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      _status = StatusUtils.error;
      notifyListeners();
    }
    // if (passwordController.text == confirmPasswordController.text) {
    //   status = StatusUtils.sucess;
    // } else {
    //   status = StatusUtils.error;
    // }
    notifyListeners();
  }

  void reset() {
    _status = StatusUtils.idle;
    notifyListeners();
  }

  bool isLiked = true;
  void isliked() {
    isLiked = !isLiked;
    notifyListeners();
  }
}
