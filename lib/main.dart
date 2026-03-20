import 'package:flutter/material.dart';
import 'package:flutter_food_log_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

//---------------------------------------
void main() async {
  WidgetsFlutterBinding
      .ensureInitialized(); //ส่วนนี้ต้องใช้สำหรับตั้งค่าให้UIสามารถเชื่อมกับSupabaseได้
  await Supabase.initialize(
    url: 'https://atzcvsmdporezvukhbsk.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF0emN2c21kcG9yZXp2dWtoYnNrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQwMTAxMDIsImV4cCI6MjA4OTU4NjEwMn0.qLiqRqKEw4SDU_y48Os70MemDmfSLPzeaieSMAw755I',
  );
  runApp(
    FlutterFoodLogApp(),
  );
}

//---------------------------------------
class FlutterFoodLogApp extends StatefulWidget {
  const FlutterFoodLogApp({super.key});

  @override
  State<FlutterFoodLogApp> createState() => _FlutterFoodLogAppState();
}

class _FlutterFoodLogAppState extends State<FlutterFoodLogApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.promptTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
