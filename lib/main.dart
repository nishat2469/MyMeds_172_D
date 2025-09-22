import 'package:flutter/material.dart';
import 'package:med/pages/SplashScreen.dart';
import 'package:med/pages/home_page.dart';
import 'package:med/pages/profilePage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main()async {
  await Supabase.initialize(url: "https://unyxhxeoctygelsnwfkt.supabase.co", anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVueXhoeGVvY3R5Z2Vsc253Zmt0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTczNDAyNDcsImV4cCI6MjA3MjkxNjI0N30.rLr3f7L9ggDdzwWZIK_-1NKT6k_HF8iT-ZSEMHji9ao");
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Splashscreen(),
    );
  }
}