import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'theme.dart';
import 'screens/01_splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://cxqibgozotfxvrcahbne.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImN4cWliZ296b3RmeHZyY2FoYm5lIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg1NjI5NzQsImV4cCI6MjA5NDEzODk3NH0.FnXGhs0raKGFd5An_HP1SVS-67KGAZpsbPKpbniGnkQ',
  );

  runApp(const AkvoApp());
}

class AkvoApp extends StatelessWidget {
  const AkvoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Akvo',
      themeMode: ThemeMode.dark,
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}