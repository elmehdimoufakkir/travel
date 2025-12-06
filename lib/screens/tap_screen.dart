import 'package:flutter/material.dart';
import 'package:travel/widgets/app_drawer.dart';
import 'package:travel/screens/categories_screens.dart';
import 'package:travel/pages/add_page.dart'; // si tu veux l’icône +
import 'package:travel/screens/favorite_screen.dart';
class TabScreen extends StatefulWidget {
  final String userName;
  final String userEmail;

  const TabScreen({
    super.key,
    required this.userName,
    required this.userEmail,
  });

  @override
  State<TabScreen> createState() => _TabScreenState();
}



class _TabScreenState extends State<TabScreen> {
  int _selectedPageIndex = 0;

  // LES PAGES DU BAS
  final List<Widget> _pages = [
    CategoriesScreens(), // 0 → Home
    FavoriteScreen(), // 1 → Favoris
    AddPage(), // 2 → Ajouter un post
  ];

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(
        userName: widget.userName,
        userEmail: widget.userEmail,
      ),

      appBar: AppBar(
        title: Text(
          _selectedPageIndex == 0
              ? "Dalilak Siya7i"
              : _selectedPageIndex == 1
              ? "Favorites"
              : "Add Post",
        ),
      ),

      body: _pages[_selectedPageIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: _selectPage,
        selectedItemColor: Colors.blueGrey,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Favorites"),

          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: "Add"),
        ],
      ),
    );
  }
}
