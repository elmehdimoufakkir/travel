import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:travel/pages/signup.dart';
import 'package:travel/pages/home.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:travel/pages/services/dadabase.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String email = "", password = "";
  String myname = "", myid = "", myimage = "";

  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController mailcontroller = TextEditingController();

  // messages d’erreur pour les champs le variable peut avoir null comme valeur 
  String? emailError;
  String? passwordError;

  // ---------------------- LOGIN FUNCTION ----------------------
  Future<void> userLogin() async {
    try {
      // reset des erreurs
      setState(() {
        emailError = null;
        passwordError = null;
      });

      // 1) Auth Firebase
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2) Récupérer les infos user dans Firestore
      QuerySnapshot querySnapshot =
          await DatabaseMethode().getUserByEmail(email);

      if (querySnapshot.docs.isEmpty) {
        setState(() {
          emailError = "Aucun utilisateur trouvé pour cet email";
        });
        return;
      }

      myid = "${querySnapshot.docs[0]["id"]}";
      myname = "${querySnapshot.docs[0]["Name"]}";
      myimage = "${querySnapshot.docs[0]["Image"]}";

      // 3) Navigation vers Home (après async → vérifier mounted)
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => Home(
            userName: myname,                 // 👈 Nom récupéré
            userEmail: email,                 // 👈 Email saisi
            // userImage: myimage,            // (optionnel si tu l’utilises dans Home)
          ),
        ),
      );
    } on FirebaseAuthException catch (e) {
      // gestion des erreurs Firebase
      if (e.code == "user-not-found") {
        setState(() {
          emailError = "Utilisateur introuvable";
          passwordError = null;
        });
      } else if (e.code == "wrong-password") {
        setState(() {
          passwordError = "Mot de passe incorrect";
          emailError = null;
        });
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur : ${e.message}")),
        );
      }
    }
  }

  // --------------------- UI ---------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('images/login.png', fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 320),
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    margin: const EdgeInsets.all(20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border:
                          Border.all(color: Colors.white.withOpacity(0.3)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // ---------- EMAIL ----------
                        TextField(
                          controller: mailcontroller,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.email),
                            hintText: 'Entrez votre email',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            errorText: emailError,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ---------- PASSWORD ----------
                        TextField(
                          controller: passwordcontroller,
                          obscureText: true,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.password),
                            hintText: 'Entrez votre password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            errorText: passwordError,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ---------- BOUTON LOGIN ----------
                        ElevatedButton(
                          onPressed: () {
                            if (mailcontroller.text.isNotEmpty &&
                                passwordcontroller.text.isNotEmpty) {
                              setState(() {
                                email = mailcontroller.text.trim();
                                password =
                                    passwordcontroller.text.trim();
                                emailError = null;
                                passwordError = null;
                              });

                              userLogin();
                            } else {
                              setState(() {
                                if (mailcontroller.text.isEmpty) {
                                  emailError =
                                      "Veuillez saisir votre email";
                                }
                                if (passwordcontroller.text.isEmpty) {
                                  passwordError =
                                      "Veuillez saisir votre mot de passe";
                                }
                              });
                            }
                          },
                          child: const Text(
                            'Log in',
                            style: TextStyle(fontSize: 20.0),
                          ),
                        ),

                        const SizedBox(height: 8.0),
                        const Center(
                            child: Text('Already have an account?')),
                        const SizedBox(height: 8.0),

                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SingnUp(),
                              ),
                            );
                          },
                          child: const Text("Sign Up"),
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
