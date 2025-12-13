import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';


import 'package:travel/pages/services/data.dart' show Trips_data;


import 'package:travel/pages/login.dart';
import 'package:travel/screens/category_trip.dart';
import 'package:travel/screens/trip_detailes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

 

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
