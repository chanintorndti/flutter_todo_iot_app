import 'package:flutter/material.dart';
import 'package:flutter_todo_iot_app/screens/add_todo.dart';
import 'package:flutter_todo_iot_app/screens/show_all_pm.dart';
import 'package:flutter_todo_iot_app/screens/show_all_todo.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  //ตั้งค่าการใช้งาน Supabase ------
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://rzjyyhrmgohozabbgytg.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJ6anl5aHJtZ29ob3phYmJneXRnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE3MzYwMDksImV4cCI6MjA3NzMxMjAwOX0.L1bK0OPjd4_uzV11m-53X7MQYeOZU8DmQ6zGpM3_UqE',
  );
  //----------------------------

  runApp(
    FlutterTodoIoTApp(),
  );
}

//++++++++++++++++++++++++++++++++++++++++

class FlutterTodoIoTApp extends StatefulWidget {
  const FlutterTodoIoTApp({super.key});

  @override
  State<FlutterTodoIoTApp> createState() => _FlutterTodoIoTAppState();
}

class _FlutterTodoIoTAppState extends State<FlutterTodoIoTApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShowAllPmUI(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
