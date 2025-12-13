import 'package:flutter/material.dart';
import 'package:travel/screens/categories_screens.dart';
import 'package:travel/screens/category_trip.dart';

// le design de chaque item de categorie
class CategorieItems extends StatelessWidget {
  final String id;
  final String title;
  final String imagess;
  const CategorieItems(this.id, this.title, this.imagess, {super.key});
  void selectCategory(BuildContext ctx) {
    Navigator.of(
      ctx,
    ).pushNamed(CategoryTrip.screenRout, arguments: {'id': id, 'title': title});
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        selectCategory(context);
      },
      splashColor: const Color.fromARGB(255, 153, 119, 196),
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15.0),
            child: Image.asset(imagess, height: 250, fit: BoxFit.cover),
          ),
          Container(
            padding: EdgeInsets.all(10),
            alignment: Alignment.bottomCenter,

            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Text(
              title,
              style: TextStyle(fontSize: 30.0, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
