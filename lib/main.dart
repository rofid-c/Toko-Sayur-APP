import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/providers/wishlist_provider.dart';
import 'core/routes/app_routes.dart';
import 'core/routes/on_generate_route.dart';
import 'core/themes/app_themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCKQEKUNzMyr2hVq1zQSlxJa0nJnFFxB1I",
      authDomain: "project-toko-sayur1-7248-742a7.firebaseapp.com",
      databaseURL: "https://project-toko-sayur1-7248-742a7-default-rtdb.firebaseio.com",
      projectId: "project-toko-sayur1-7248-742a7",
      storageBucket: "project-toko-sayur1-7248-742a7.appspot.com",
      messagingSenderId: "62760908095",
      appId: "1:62760908095:web:a2f4941c72bb80a7fccf8a"
    ),
  );
  runApp(
    ChangeNotifierProvider(
      create: (_) => WishlistProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eGrocery',
      theme: AppTheme.defaultTheme,
      onGenerateRoute: RouteGenerator.onGenerate,
      initialRoute: AppRoutes.onboarding,
    );
  }
}
