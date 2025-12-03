import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:travel/pages/signup.dart';
import 'package:supabase/supabase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
  url: 'https://ccptozaguyorodseutfc.supabase.co',
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNjcHRvemFndXlpb3Jkc2V1dGZjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ2OTE5MjUsImV4cCI6MjA4MDI2NzkyNX0.k6oYdJKIE8pSYiD0WP3yTDujl_Jx0Zj4tUHzoj3M_k4',
);


  
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  await Firebase.initializeApp(); // si tu utilises encore Auth, sinon tu peux enlever
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SingnUp(),
    );
  }
}
