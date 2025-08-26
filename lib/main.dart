import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'search_history_provider.dart';
import 'products_provider.dart';
import 'home.dart';
import 'cart_provider.dart';
import 'favorites_provider.dart';
import 'sign_in.dart';
import 'sign_up.dart';
import 'auth_provider.dart';
import 'SplashScreen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers:[
          ChangeNotifierProvider(create: (_) => ProductsProvider()),
          ChangeNotifierProvider(create: (_) => CartProvider()),
          ChangeNotifierProvider(create: (_) => FavoritesProvider()),
          ChangeNotifierProvider(create: (_) => AuthProviders()),
          ChangeNotifierProvider(create: (_) => SearchHistoryProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const Splashscreen(),
        routes: {
          '/home': (context) => const MainScreen(),
          '/login': (context) => const Login(),
          '/signup': (context) => const SignUp(),
        },
      ),
    );
  }
}


