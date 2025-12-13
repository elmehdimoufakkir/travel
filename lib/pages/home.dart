import 'dart:io';
import 'package:flutter/material.dart';
import 'package:travel/pages/add_page.dart';
import 'package:travel/pages/favorites_page.dart';
import 'package:travel/widgets/app_drawer.dart';
import 'package:travel/widgets/post_statigue_card.dart';
import 'package:travel/pages/services/data.dart';

class Home extends StatefulWidget {
  static const String screenRoute = 'home';
  
  final String userName;
  final String userEmail;

  const Home({super.key, required this.userName, required this.userEmail});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //  posts ajoutés depuis AddPage
  final List<Map<String, String>> posts = [];

  //  pour CHAQUE post dynamique (même longueur que posts)
  final List<bool> favList = []; // cœur rouge
  final List<bool> likeList = []; // 👍 bleu
  final List<bool> dislikeList = []; // 👎 bleu

  //  pour la carte fixe Taj Mahal
  bool mainFav = false;
  bool mainLike = false;
  bool mainDislike = false;

  //  index de la bottom navigation
  int _selectedIndex = 0;

  //  gestion de la navigation du bas
  Future<void> _onItemTapped(int index) async {
    if (index == 2) {
      // Onglet Post → ouvrir AddPage
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AddPage()),
      );

      if (result != null && mounted) {
        setState(() {
          final map = Map<String, String>.from(result as Map);
          posts.add(map);
          favList.add(false);
          likeList.add(false);
          dislikeList.add(false);
          _selectedIndex = 0; // revenir sur Home
        });
      }
    } else {
      setState(() {
        _selectedIndex = index; // Home ou Favorites
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // choisir le body et le titre selon l’onglet sélectionné
    late Widget body;
    late String title;

    switch (_selectedIndex) {
      case 0:
        title = 'Travelers';
        body = _buildHomeBody(context); // ton design
        break;
      case 1:
        title = 'Favorites';
        body = const FavoritesPage();
        break;
      default:
        title = 'Travelers';
        body = _buildHomeBody(context);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color.fromARGB(255, 187, 144, 225),
      ),

      drawer: AppDrawer(
        userName: widget.userName, // 👈
        userEmail: widget.userEmail, // 👈
      ),

      body: body,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color.fromARGB(255, 192, 146, 233),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: 'Post',
          ),
        ],
      ),
    );
  }

  // ================== TON DESIGN TRAVELERS (HOME) ==================
  Widget _buildHomeBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // ================== HEADER + BANNER ==================
          Stack(
            children: [
              Image.asset(
                'images/home.png',
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height / 2.5,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 40.0, right: 20.0),
                child: Row(children: [const SizedBox(width: 20.0)]),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 160.0, left: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Travelers',
                      style: TextStyle(
                        fontFamily: 'Lato',
                        color: Colors.white,
                        fontSize: 60.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'Travel Community App',
                      style: TextStyle(
                        fontFamily: 'Lato',
                        color: Color.fromARGB(205, 255, 255, 255),
                        fontSize: 20.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  left: 30.0,
                  right: 30.0,
                  top: MediaQuery.of(context).size.height / 2.7,
                ),
                child: Material(
                  elevation: 5.0,
                  borderRadius: BorderRadius.circular(10.0),
                  child: Container(
                    padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(width: 1.5),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Search your destination',
                        suffixIcon: Icon(Icons.search),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40.0),

          Column(
            children: [
              ...Poststatique_data.map(
                (post) => PostStatiqueCard(post: post),
              ).toList(),
            ],
          ),

          const SizedBox(height: 20.0),

          // ================== CARTES DYNAMIQUES (posts ajoutés) ==================
          for (int i = 0; i < posts.length; i++)
            _buildUserPostCard(posts[i], i),
        ],
      ),
    );
  }

  // ================== CARTE D'UN POST UTILISATEUR ==================
  Widget _buildUserPostCard(Map<String, String> post, int index) {
    return Container(
      margin: const EdgeInsets.only(left: 30.0, right: 30.0, bottom: 20),
      child: Material(
        elevation: 3.0,
        borderRadius: BorderRadius.circular(20.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // header
              Padding(
                padding: const EdgeInsets.only(top: 20.0, left: 10.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.deepPurple.shade100,
                      child: const Icon(
                        Icons.person,
                        color: Colors.deepPurple,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 15.0),
                    Text(
                      widget.userName,
                      style: const TextStyle(
                        fontFamily: 'Lato',
                        color: Colors.black,
                        fontSize: 20.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20.0),

              // image
              ClipRRect(
                borderRadius: BorderRadius.circular(0),
                child: Image.file(
                  File(post['imagePath']!),
                  width: double.infinity,
                  height: 230,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 5.0),

              // location
              Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.blue),
                    Text(
                      '${post["placeName"]}, ${post["cityName"]}',
                      style: const TextStyle(
                        fontFamily: 'Lato',
                        color: Colors.black,
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 5.0),

              // caption
              Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: Text(
                  post['caption'] ?? '',
                  style: const TextStyle(
                    fontFamily: 'Lato',
                    color: Colors.black,
                    fontSize: 20.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 10.0),
            ],
          ),
        ),
      ),
    );
  }
}
