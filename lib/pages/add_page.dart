import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final ImagePicker _picker = ImagePicker();
  File? selectedImage;

  TextEditingController placenamecontroller = TextEditingController();
  TextEditingController citynamecontroller = TextEditingController();
  TextEditingController captioncontroller = TextEditingController();

  bool _isPosting = false;

  // ---------- choisir l'image dans la galerie ----------
  Future<void> getImage() async {
    final XFile? image =
        await _picker.pickImage(source: ImageSource.gallery);

    if (image == null) return;

    setState(() {
      selectedImage = File(image.path);
    });
  }

  // ---------- "Poster" localement ----------
  Future<void> onPost() async {
    if (selectedImage == null ||
        placenamecontroller.text.isEmpty ||
        citynamecontroller.text.isEmpty ||
        captioncontroller.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Choisis une image et remplis tous les champs"),
        ),
      );
      return;
    }

    setState(() {
      _isPosting = true;
    });

    final postData = {
      "imagePath": selectedImage!.path,
      "placeName": placenamecontroller.text.trim(),
      "cityName": citynamecontroller.text.trim(),
      "caption": captioncontroller.text.trim(),
    };

    Navigator.pop(context, postData); //  on renvoie les données à Home
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            margin: const EdgeInsets.all(3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---- HEADER ----
                Padding(
                  padding: const EdgeInsets.only(
                    left: 20.0,
                    top: 33.0,
                    right: 20,
                  ),
                  child: Row(
                    children: [
                      Material(
                        elevation: 3.0,
                        borderRadius: BorderRadius.circular(30.0),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30.0),
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(5.0),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 212, 158, 237),
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new_outlined,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width / 4.5,
                      ),
                      const Text(
                        ' Add post ',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 212, 158, 237),
                          fontSize: 28.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30.0),

                // ---- CONTENU ----
                Container(
                  padding: const EdgeInsets.only(
                    top: 3.0,
                    left: 5.0,
                    right: 5.0,
                    bottom: 20,
                  ),
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 231, 229, 229),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30.0),
                      topRight: Radius.circular(30.0),
                    ),
                  ),
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // IMAGE / CAMERA
                      GestureDetector(
                        onTap: getImage,
                        child: selectedImage != null
                            ? Center(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(
                                    selectedImage!,
                                    height: 170.0,
                                    width: 180.0,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              )
                            : Center(
                                child: Container(
                                  height: 170.0,
                                  width: 180.0,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.black45,
                                      width: 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_outlined,
                                  ),
                                ),
                              ),
                      ),

                      const SizedBox(height: 20.0),

                      // PLACE NAME
                      const Text(
                        ' Place Name  ',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15.0),
                      Container(
                        padding: const EdgeInsets.only(left: 20.0),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(144, 252, 250, 250),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: placenamecontroller,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter Place Name",
                          ),
                        ),
                      ),

                      const SizedBox(height: 10.0),

                      // CITY NAME
                      const Text(
                        ' City Name  ',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      Container(
                        padding: const EdgeInsets.only(left: 20.0),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(144, 252, 250, 250),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: citynamecontroller,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter City  Name",
                          ),
                        ),
                      ),

                      const SizedBox(height: 10.0),

                      // CAPTION
                      const Text(
                        ' Caption',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15.0),
                      Container(
                        padding: const EdgeInsets.only(left: 20.0),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(144, 252, 250, 250),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: captioncontroller,
                          maxLines: 6,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter Caption .....",
                          ),
                        ),
                      ),

                      const SizedBox(height: 30.0),

                      // BUTTON POST
                      Center(
                        child: SizedBox(
                          height: 40.0,
                          width: MediaQuery.of(context).size.width / 2,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:const Color.fromARGB(255, 212, 158, 237),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: _isPosting ? null : onPost,
                            child: _isPosting
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    'Post',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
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
    );
  }
}
