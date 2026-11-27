import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:flutter_cake_shop_project/screens/splash_screen_ui.dart";

void main() {
  runApp(const CakeShopApp());
}

class CakeShopApp extends StatelessWidget {
  const CakeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Cake Call Fast",
      theme: ThemeData(
        primarySwatch: Colors.pink,
        textTheme: GoogleFonts.kanitTextTheme(),
      ),
      home: const SplashScreenUI(),
    );
  }
}

