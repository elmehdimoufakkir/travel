import 'package:flutter/material.dart';
import 'package:travel/models/trip.dart';
import 'package:travel/widgets/trip_items.dart';


class CategoryTrip extends StatefulWidget {
  static const screenRout = '/category-trips';
  final List<Trip> availableTrips;

  CategoryTrip(this.availableTrips);

  @override
  State<CategoryTrip> createState() => _CategoryTripState();
}

class _CategoryTripState extends State<CategoryTrip> {
  late String categoryTitle;
  late List<Trip> displayTrips;
  @override
  void initState() {
    // 🔥 très important
    super.initState();
  }

  @override
  void didChangeDependencies() {
    final routeArgs =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;

    final categoryId = routeArgs['id']!;
    categoryTitle = routeArgs['title']!;
    displayTrips = widget.availableTrips.where((trip) {
      return trip.categories.contains(categoryId);
    }).toList();

    super.didChangeDependencies();
  }

  void _removeTrip(String tripId) {
    setState(() {
      displayTrips.retainWhere((trip) => trip.id == tripId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(categoryTitle)),
      body: ListView.builder(
        itemBuilder: (ctx, index) {
          return TripItems(
            id: displayTrips[index].id,
            title: displayTrips[index].title,
            image: displayTrips[index].image,
            duration: displayTrips[index].duration,
            triptype: displayTrips[index].triptype,
            season: displayTrips[index].season,
            removeItems: _removeTrip,
          );
        },
        itemCount: displayTrips.length,
      ),
    );
  }
}
