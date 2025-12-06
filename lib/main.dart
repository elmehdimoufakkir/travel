import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:travel/data.dart' show Trips_data;
import 'package:travel/models/trip.dart';

import 'package:travel/pages/login.dart';
import 'package:travel/screens/category_trip.dart';
import 'package:travel/screens/trip_detailes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔹 Supabase
  await Supabase.initialize(
    url: 'https://ccptozaguyorodseutfc.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNjcHRvemFndXlpb3Jkc2V1dGZjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ2OTE5MjUsImV4cCI6MjA4MDI2NzkyNX0.k6oYdJKIE8pSYiD0WP3yTDujl_Jx0Zj4tUHzoj3M_k4',
  );

  // 🔹 Mode plein écran
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  // 🔹 Firebase
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 1er écran : Login
      home: const LoginPage(),

      // Routes nommées
      routes: {
        // Quand tu veux ouvrir les trips par catégorie :
        // Navigator.pushNamed(context, CategoryTrip.screenRout, arguments: {...});
        CategoryTrip.screenRout: (ctx) => CategoryTrip(Trips_data),

        // Détails d’un voyage
        TripDetailes.screenRoute: (ctx) => const TripDetailes(),
      },
    );
  }
}
