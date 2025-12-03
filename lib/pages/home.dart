import 'dart:io';
import 'package:flutter/material.dart';
import 'package:travel/pages/add_page.dart';
import 'package:travel/pages/top_places.dart';

class Home extends StatefulWidget {
  static const String screenRoute = 'home';
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // 📝 posts ajoutés depuis AddPage
  final List<Map<String, String>> posts = [];

  // 👇 pour CHAQUE post dynamique (même longueur que posts)
  final List<bool> favList = [];        // cœur rouge
  final List<bool> likeList = [];       // 👍 bleu
  final List<bool> dislikeList = [];    // 👎 bleu

  // 👇 pour la carte fixe Taj Mahal
  bool mainFav = false;
  bool mainLike = false;
  bool mainDislike = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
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
                  child: Row(
                    children: [
                      const SizedBox(width: 20.0),
                      Material(
                        elevation: 3.0,
                        borderRadius: BorderRadius.circular(10.0),
                        child: Container(
                          padding: const EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const TopPlaces(),
                                ),
                              );
                            },
                            child: Image.asset(
                              'images/pin.png',
                              width: 40.0,
                              height: 40.0,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),

                      // --------- BOUTON + : ouvre AddPage ----------
                      GestureDetector(
                        onTap: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AddPage(),
                            ),
                          );

                          // result = {imagePath, placeName, cityName, caption}
                          if (result != null && mounted) {
                            setState(() {
                              posts.add(Map<String, String>.from(result as Map));
                              favList.add(false);
                              likeList.add(false);
                              dislikeList.add(false);
                            });
                          }
                        },
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(10.0),
                          child: Container(
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.blue,
                              size: 30.0,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20.0),
                      Material(
                        elevation: 3.0,
                        borderRadius: BorderRadius.circular(60.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(60.0),
                          child: Image.asset(
                            'images/boy.jpg',
                            width: 50.0,
                            height: 50.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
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
                      padding:
                          const EdgeInsets.only(left: 20.0, right: 20.0),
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

            // ================== CARTE STATIQUE TAJ MAHAL ==================
            Container(
              margin: const EdgeInsets.only(left: 30.0, right: 30.0),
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
                        padding:
                            const EdgeInsets.only(top: 20.0, left: 10.0),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(30.0),
                              child: Image.asset(
                                'images/boy.jpg',
                                height: 50,
                                width: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 15.0),
                            const Text(
                              'Shivam Gupta',
                              style: TextStyle(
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
                      Image.asset('images/tajmahal.jpg'),
                      const SizedBox(height: 5.0),

                      // location
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Row(
                          children: const [
                            Icon(Icons.location_on, color: Colors.blue),
                            Text(
                              'Taj Mahal,Agra, India',
                              style: TextStyle(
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

                      // description
                      const Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Text(
                          'lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                          style: TextStyle(
                            fontFamily: 'Lato',
                            color: Colors.black,
                            fontSize: 20.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10.0),

                      // ---------- LIKE / DISLIKE (carte fixe) ----------
                      Padding(
                        padding:
                            const EdgeInsets.only(left: 20.0, bottom: 30.0),
                        child: Row(
                          children: [
                            // ❤️ FAVORITE
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  mainFav = !mainFav;
                                });
                              },
                              child: Icon(
                                mainFav
                                    ? Icons.favorite
                                    : Icons.favorite_outline,
                                color:
                                    mainFav ? Colors.red : Colors.black54,
                                size: 30.0,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            const Text(
                              'Like',
                              style: TextStyle(
                                fontFamily: 'Lato',
                                color: Colors.black,
                                fontSize: 18.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 20.0),

                            // 👍 LIKE
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  mainLike = !mainLike;
                                  if (mainLike) mainDislike = false;
                                });
                              },
                              child: Icon(
                                mainLike
                                    ? Icons.thumb_up
                                    : Icons.thumb_up_outlined,
                                color: mainLike
                                    ? Colors.blue
                                    : Colors.black54,
                                size: 30,
                              ),
                            ),

                            const SizedBox(width: 20),

                            // 👎 DISLIKE
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  mainDislike = !mainDislike;
                                  if (mainDislike) mainLike = false;
                                });
                              },
                              child: Icon(
                                mainDislike
                                    ? Icons.thumb_down
                                    : Icons.thumb_down_outlined,
                                color: mainDislike
                                    ? Colors.blue
                                    : Colors.black54,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20.0),

            // ================== CARTES DYNAMIQUES (posts ajoutés) ==================
            for (int i = 0; i < posts.length; i++)
              _buildUserPostCard(posts[i], i),
          ],
        ),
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
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30.0),
                      child: Image.asset(
                        'images/boy.jpg',
                        height: 50,
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 15.0),
                    const Text(
                      'Shivam Gupta',
                      style: TextStyle(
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

              // ---------- LIKE / DISLIKE (carte dynamique) ----------
              Padding(
                padding:
                    const EdgeInsets.only(left: 20.0, bottom: 30.0),
                child: Row(
                  children: [
                    // ❤️ FAVORITE
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          favList[index] = !favList[index];
                        });
                      },
                      child: Icon(
                        favList[index]
                            ? Icons.favorite
                            : Icons.favorite_outline,
                        color: favList[index]
                            ? Colors.red
                            : Colors.black54,
                        size: 30.0,
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    const Text(
                      'Like',
                      style: TextStyle(
                        fontFamily: 'Lato',
                        color: Colors.black,
                        fontSize: 18.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 20.0),

                    // 👍 LIKE
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          likeList[index] = !likeList[index];
                          if (likeList[index]) {
                            dislikeList[index] = false;
                          }
                        });
                      },
                      child: Icon(
                        likeList[index]
                            ? Icons.thumb_up
                            : Icons.thumb_up_outlined,
                        color: likeList[index]
                            ? Colors.blue
                            : Colors.black54,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 20),

                    // 👎 DISLIKE
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          dislikeList[index] = !dislikeList[index];
                          if (dislikeList[index]) {
                            likeList[index] = false;
                          }
                        });
                      },
                      child: Icon(
                        dislikeList[index]
                            ? Icons.thumb_down
                            : Icons.thumb_down_outlined,
                        color: dislikeList[index]
                            ? Colors.blue
                            : Colors.black54,
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
