import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/providers/cart_provider.dart';
import 'core/providers/wishlist_provider.dart';
import 'core/routes/app_routes.dart';
import 'core/routes/on_generate_route.dart';
import 'core/themes/app_themes.dart';

void main() async {
  // Pastikan semua plugin siap sebelum kode lain dijalankan
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Supabase
  await Supabase.initialize(
    url: 'https://cdyjczaylxczfcqlzuxr.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNkeWpjemF5bHhjemZjcWx6dXhyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQyOTU4MzksImV4cCI6MjA3OTg3MTgzOX0.v5hEFMixtP3VjJihfDuFkWBrduQb1Mlby_CIVCuIEU0',
  );

  // Menjalankan aplikasi setelah layanan siap
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => WishlistProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Grocery App',
        theme: AppTheme.defaultTheme,
        initialRoute: AppRoutes.onboarding,
        onGenerateRoute: RouteGenerator.onGenerate,
      ),
    ),
  );
}
