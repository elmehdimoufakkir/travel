import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';
import 'package:travel/pages/home.dart';
import 'package:travel/pages/services/shared.dart';
import 'login.dart';
import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:travel/pages/services/dadabase.dart';

class SingnUp extends StatefulWidget {
  const SingnUp({super.key});

  @override
  State<SingnUp> createState() => _SingnUpState();
}

class _SingnUpState extends State<SingnUp> {
  String email = "", password = "", name = "";
  TextEditingController namecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController mailcontroler = TextEditingController();
  registration() async {
    if (namecontroller.text != "" && mailcontroler.text != "") {
      try {
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);
        String id = randomAlphaNumeric(10);
        Map<String, dynamic> userInfoMap = {
          "Name": namecontroller.text,
          "Email": mailcontroler.text,
          "Image":
              "https://firebasestorage.googleapis.com/v0/b/barberapp-ebcc1.appspot.com/o/profile_image.png?alt=media",
          "id": id,
          "Password":passwordcontroller.text
        };
        await SharedPreferenceHelper().saveUserDisplayName(namecontroller.text);
        await SharedPreferenceHelper().saveUserEmail(mailcontroler.text);
        await SharedPreferenceHelper().saveUserId(id);
        await SharedPreferenceHelper().saveUserImage(
          "https://firebasestorage.googleapis.com/v0/b/barberapp-ebcc1.appspot.com/o/profile_image.png?alt=media",
        );
        await SharedPreferenceHelper().saveUserPassword(password);

        
        await DatabaseMethode().addUserDetail(userInfoMap, id).then((value) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.green,
              content: Text(
                "Registered Sucsssesfuly",
                style: TextStyle(fontSize: 20.0, color: Colors.white),
              ),
            ),
          );
         // après un sign up réussi :
Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => Home(
      userName: namecontroller.text.trim(),
      userEmail: mailcontroler.text.trim(),
    ),
  ),
);
        });
      } on FirebaseAuthException catch (e) {
        if (e.code == "weak-password") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.orangeAccent,
              content: Text(
                "Password Proviaded is too weak",
                style: TextStyle(fontSize: 18.0),
              ),
            ),
          );
        } else if (e.code == "email-already-in-use") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.orangeAccent,
              content: Text(
                "Account Already existe",
                style: TextStyle(fontSize: 18.0),
              ),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('images/ffpng.png', fit: BoxFit.cover),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 280),
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    margin: EdgeInsets.all(20),
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.3)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,

                      children: [
                        TextField(
                          cursorColor: Colors.white,
                          controller: namecontroller,
                          onChanged: (value) {
                            name = value;
                          },
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.person),

                            hintText: 'Entre your Name',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        TextField(
                          controller: mailcontroler,
                          onChanged: (value) {
                            email = value;
                          },
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.email),
                            hintText: 'Entrez votre email',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: passwordcontroller,
                          obscureText: true,
                          onChanged: (value) {
                            password = value;
                          },
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.password),
                            hintText: 'Entrez votre password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () async {
                            if (passwordcontroller.text != "" &&
                                namecontroller.text != "" &&
                                mailcontroler.text != "") {
                              setState(() {
                                name = namecontroller.text;
                                email = mailcontroler.text;
                                password = passwordcontroller.text;
                              });
                              registration();
                            }
                          },
                          child: Text(
                            'Sing Up ',
                            style: TextStyle(fontSize: 20.0),
                          ),
                        ),
                        SizedBox(height: 8.0),
                        Center(child: Text('already have an account?')),
                        SizedBox(height: 8.0),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          },
                          child: Text("Sing in"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
