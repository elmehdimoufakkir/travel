import 'package:travel/models/trip.dart';

final Set<String> favoriteTripIds = {};

bool isFavorite(Trip trip) => favoriteTripIds.contains(trip.id);

bool toggleFavorite(Trip trip) {
  if (isFavorite(trip)) {
    favoriteTripIds.remove(trip.id);
    return false; // retiré
  } else {
    favoriteTripIds.add(trip.id);
    return true; // ajouté
  }
}
