import 'package:flutter/material.dart';

class CategorieItems extends StatelessWidget {
  final String title;
  final String imagess;
  CategorieItems(this.title, this.imagess);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
      Image.asset(imagess,height: 250,
      fit: BoxFit.cover,),
      Container(
        child: Text(title),
      ),
      ],
      
    );
  }
}
