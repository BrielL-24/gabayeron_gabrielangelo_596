import 'package:flutter/material.dart';
import 'package:modelhandling/screen/homepage.dart';
import 'package:modelhandling/screen/login_screen.dart';
import 'package:modelhandling/screen/product_screen.dart';
import 'package:modelhandling/screen/student_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:modelhandling/screen/chat_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://lyqhvbjffeitwpuuicbg.supabase.co", 
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imx5cWh2YmpmZmVpdHdwdXVpY2JnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA4ODQ0OTUsImV4cCI6MjA4NjQ2MDQ5NX0.XGdDwKearHeGW0RpkfioZ9kD3IlEOgEGjTePxc7kaZ4");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ChatPage(username: 'Baba',),
    );
  }
}