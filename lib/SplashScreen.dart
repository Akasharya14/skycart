import 'package:flutter/material.dart';
import 'sign_in.dart';
class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});
  @override
  State<Splashscreen> createState() => _SplashscreenState();
}
class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Login()),
      );
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body:Column(
        children: [
          Padding(padding: EdgeInsets.only(top: 30),
          ),
          SizedBox(height: 50),
        Center(
        child: Image.asset("assets/splash.webp",
        ),
        ),
          SizedBox(height: 20),
          Text(
            ' SkyCart',
            style: TextStyle(
              color: Colors.white,
              fontSize: 74,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Shop smart. Shop easy.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 20,
            ),
          ),
          SizedBox(height: 18),
          Icon(
            Icons.shopping_bag,
            color: Colors.white,
            size: 130,
          )
       ],
      ),
    );
  }
}
