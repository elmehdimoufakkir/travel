import 'package:flutter/material.dart';
import 'package:travel/data.dart';
import 'package:travel/models/trip.dart';
import 'package:travel/screens/trip_detailes.dart'; // accès à favoriteTripIds

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔥 Récupération des voyages favoris par ID
    final List<Trip> favoriteTrips = Trips_data
        .where((trip) => favoriteTripIds.contains(trip.id))
        .toList();

    // Si aucun favoris :
    if (favoriteTrips.isEmpty) {
      return const Center(
        child: Text(
          "No favorites yet ❤️",
          style: TextStyle(fontSize: 20),
        ),
      );
    }

    // Sinon afficher la liste :
    return ListView.builder(
      itemCount: favoriteTrips.length,
      itemBuilder: (ctx, index) {
        final trip = favoriteTrips[index];

        return Card(
          margin: const EdgeInsets.all(12),
          elevation: 3,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                trip.image,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              trip.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            trailing: const Icon(Icons.star, color: Colors.amber),
            onTap: () {
              Navigator.pushNamed(
                context,
                TripDetailes.screenRoute,
                arguments: trip.id,
              );
            },
          ),
        );
      },
    );
  }
}
