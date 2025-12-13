import 'package:flutter/material.dart';
import 'package:travel/pages/services/data.dart';
import 'package:travel/models/trip.dart';
import 'package:travel/screens/trip_detailes.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    final List<Trip> favTrips = Trips_data
        .where((trip) => favoriteTripIds.contains(trip.id))
        .toList();

    if (favTrips.isEmpty) {
      return const Center(
        child: Text('No favorites yet', style: TextStyle(fontSize: 18)),
      );
    }

    return ListView.builder(
      itemCount: favTrips.length,
      itemBuilder: (ctx, i) {
        final trip = favTrips[i];

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(trip.image, width: 60, height: 60, fit: BoxFit.cover),
            ),
            title: Text(trip.title),
            trailing: IconButton(
              icon: const Icon(Icons.star, color: Colors.amber),
              onPressed: () {
                setState(() {
                  toggleFavorite(trip); // retirer des favoris
                });
              },
            ),
            onTap: () async {
              await Navigator.pushNamed(
                context,
                TripDetailes.screenRoute,
                arguments: trip.id,
              );
              setState(() {}); // refresh après retour
            },
          ),
        );
      },
    );
  }
}
