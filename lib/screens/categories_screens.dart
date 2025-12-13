import 'package:flutter/material.dart';
import '../pages/services/data.dart';
import '../widgets/categorie_items.dart';

class CategoriesScreens extends StatelessWidget {
  const CategoriesScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tourist guide")),
      body: GridView(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          childAspectRatio: 0.77,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        children: Categories_data.map(
          (catData) => CategorieItems(
            catData.idd,        //  1er param = id
            catData.title,     //  2e param = title
            catData.imagess,   //  3e param = image
          ),
        ).toList(),
      ),
    );
  }
}

