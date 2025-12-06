import 'package:flutter/material.dart';
import 'package:supabase/supabase.dart';
import 'package:travel/models/trip.dart';
import 'package:travel/screens/trip_detailes.dart';

class TripItems extends StatelessWidget {
  final String id;
  final String title;
  final String image;
  final int duration;
  final Triptype triptype;
  final Season season;
  final Function removeItems;
  const TripItems({
    super.key,
    required this.id,
    required this.title,
    required this.image,
    required this.duration,
    required this.triptype,
    required this.season,
    required this.removeItems,
  });
  String get sessionText {
    switch (season) {
      case Season.Winter:
        return "Winter";
        break;

      case Season.Summer:
        return "Summer";
        break;

      case Season.Spring:
        return "Spring";
        break;

      case Season.Autumn:
        return "Autumn";
        break;
      default:
        return "No defind ";
    }
  }

  String get tripTypeText {
    switch (triptype) {
      case Triptype.Exploration:
        return "Exploration";
        break;

      case Triptype.Recovery:
        return "Recovery";
        break;

      case Triptype.Activities:
        return "Activities";
        break;

      case Triptype.Therapy:
        return "Therapy";
        break;
      default:
        return "No defind ";
    }
  }

  void selectTrip(BuildContext context) {
    Navigator.of(
      context,
    ).pushNamed(TripDetailes.screenRoute, arguments: id).then((onValue) {
      if (onValue != null) {
        removeItems(onValue);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => selectTrip(context),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 7.0,
        margin: EdgeInsets.all(10),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                  child: Image.asset(
                    image,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: 250,
                  alignment: Alignment.bottomLeft,
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: AlignmentGeometry.topCenter,
                      end: AlignmentGeometry.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0),
                        Colors.black.withOpacity(0.8),
                      ],
                      stops: [0.6, 1],
                    ),
                  ),
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,

                      fontSize: 24.0,
                      overflow: TextOverflow.fade,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.today,
                        color: const Color.fromARGB(255, 186, 133, 236),
                      ),
                      SizedBox(width: 6),

                      Text('$duration jour'),
                    ],
                  ),

                  Row(
                    children: [
                      Icon(
                        Icons.sunny,
                        color: const Color.fromARGB(255, 186, 133, 236),
                      ),
                      SizedBox(width: 6),

                      Text(sessionText),
                    ],
                  ),

                  Row(
                    children: [
                      Icon(
                        Icons.family_restroom,
                        color: const Color.fromARGB(255, 186, 133, 236),
                      ),
                      SizedBox(width: 6),

                      Text(tripTypeText),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
