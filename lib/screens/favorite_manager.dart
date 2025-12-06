import 'package:travel/models/trip.dart';

List<Trip> favoriteTrips = [];

bool isFavorite(Trip trip) {
  return favoriteTrips.contains(trip);
}

void toggleFavorite(Trip trip) {
  if (isFavorite(trip)) {
    favoriteTrips.remove(trip);
  } else {
    favoriteTrips.add(trip);
  }
}
