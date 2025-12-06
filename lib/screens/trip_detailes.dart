import 'package:flutter/material.dart';
import 'package:travel/data.dart';
import 'package:travel/models/trip.dart';

/// ---------- Gestion simple des favoris (trip.id) ----------
final Set<String> favoriteTripIds = {};

bool isFavorite(Trip trip) => favoriteTripIds.contains(trip.id);

void toggleFavorite(Trip trip) {
  if (isFavorite(trip)) {
    favoriteTripIds.remove(trip.id);
  } else {
    favoriteTripIds.add(trip.id);
  }
}

/// ---------- Écran de détails du voyage ----------
class TripDetailes extends StatefulWidget {
  static const String screenRoute = '/trip-detailes';

  const TripDetailes({super.key});

  @override
  State<TripDetailes> createState() => _TripDetailesState();
}

class _TripDetailesState extends State<TripDetailes> {
  @override
  Widget build(BuildContext context) {
    // on récupère l'id passé dans Navigator.pushNamed(...)
    final tripId = ModalRoute.of(context)!.settings.arguments as String;

    final Trip selectedTrip =
        Trips_data.firstWhere((trip) => trip.id == tripId);

    return Scaffold(
      appBar: AppBar(
        title: Text(selectedTrip.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ========= IMAGE PRINCIPALE =========
            SizedBox(
              height: 250,
              width: double.infinity,
              child: Image.asset(
                selectedTrip.image,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            // ========= ACTIVITIES =========
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Activities',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F0FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: selectedTrip.activities.length,
                  itemBuilder: (ctx, index) => Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 6.0),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(selectedTrip.activities[index]),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ========= DAILY PROGRAM =========
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Daily program',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: selectedTrip.program.length,
                itemBuilder: (ctx, index) => Card(
                  elevation: 3,
                  margin:
                      const EdgeInsets.symmetric(vertical: 6.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.purple.shade100,
                      child: Text(
                        'Day${index + 1}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.purple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(selectedTrip.program[index]),

                    // ⭐ Bouton favoris (remplace l’ancienne poubelle)
                    trailing: IconButton(
                      icon: Icon(
                        isFavorite(selectedTrip)
                            ? Icons.star
                            : Icons.star_border,
                        color: isFavorite(selectedTrip)
                            ? Colors.amber
                            : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          toggleFavorite(selectedTrip);
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isFavorite(selectedTrip)
                                  ? 'Added to favorites ⭐'
                                  : 'Removed from favorites',
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
