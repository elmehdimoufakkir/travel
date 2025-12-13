import 'package:flutter/material.dart';
import 'package:travel/models/poststatique.dart';

class PostStatiqueCard extends StatelessWidget {
  final Poststatique post;

  const PostStatiqueCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: Material(
        elevation: 3,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Padding(
                padding: const EdgeInsets.only(top: 20, left: 10),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage(post.authorAvatar),
                    ),
                    const SizedBox(width: 15),
                    Text(
                      post.authorName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // IMAGE POST
              Image.asset(post.postImage),

              const SizedBox(height: 5),

              // LOCATION
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.blue),
                    Text(
                      post.location,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 5),

              // DESCRIPTION
              Padding(
                padding: const EdgeInsets.only(left: 10, bottom: 20),
                child: Text(
                  post.description,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
