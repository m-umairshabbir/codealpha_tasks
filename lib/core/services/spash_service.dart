import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:snipscholar/core/Config/route/route_names.dart';

class SplashService {
  void isLogin(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 3));

    // Check user login status
    final user = FirebaseAuth.instance.currentUser;

    if (!context.mounted) return; // ✅ Prevent use of disposed context

    if (user != null) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        RouteNames.landingScreen, // <-- Your authenticated screen
            (route) => false,
      );
    } else {
      Navigator.pushNamedAndRemoveUntil(
        context,
        RouteNames.signInScreen,
            (route) => false,
      );
    }
  }
}
