import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:world_quest/core/data/user_data.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';
import 'package:world_quest/on_boarding/screens/sign_in.dart';
import 'package:world_quest/features/profile/screens/profile_screen.dart';

// CONTROLLERS
final TextEditingController userName = TextEditingController();
final TextEditingController emailCon = TextEditingController();
final TextEditingController passWordCon = TextEditingController();
final TextEditingController confirmPassCon = TextEditingController();

// USERNAME INPUT
Widget inputUserName() {
  return TextField(
    controller: userName,
    keyboardType: TextInputType.name,
    decoration: InputDecoration(
      hintText: 'Enter your full name',
      labelText: 'John Jounson',
      filled: true,
      errorBorder: OutlineInputBorder(borderSide: BorderSide()),
    ),
  );
}

// EMAIL INPUT
Widget inputUserEmail() {
  return TextField(
    controller: emailCon,
    keyboardType: TextInputType.emailAddress,
    decoration: const InputDecoration(
      hintText: 'Enter your Email',
      labelText: 'Email',
      filled: true,
    ),
  );
}

// PASSWORD INPUT
Widget inputPass() {
  return TextField(
    controller: passWordCon,
    keyboardType: TextInputType.visiblePassword,
    obscureText: true,
    decoration: const InputDecoration(
      hintText: 'Enter your password',
      labelText: 'Password',
      filled: true,
    ),
  );
}

// CONFIRM PASSWORD INPUT
Widget inputConfirmPass() {
  return TextField(
    controller: confirmPassCon,
    obscureText: true,
    decoration: const InputDecoration(
      hintText: 'Confirm your password',
      labelText: 'Confirm Password',
      filled: true,
    ),
  );
}

// SHOW ERROR SNACKBAR
void showError(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
}

// FRIENDLY FIREBASE MESSAGES
String authMessage(FirebaseAuthException e) {
  switch (e.code) {
    case 'email-already-in-use':
      return 'That email already has an account. Try signing in.';
    case 'invalid-email':
      return 'Invalid email!';
    case 'weak-password':
      return 'Please choose a stronger password.';
    case 'network-request-failed':
      return 'No connection. Check your internet and try again.';
    default:
      return e.message ?? 'Sign up failed. Please try again.';
  }
}

// MAIN

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,

              padding: const EdgeInsets.all(25),
              child: Column(
                spacing: 15,
                children: [
                  const SizedBox(height: 15),
                  // PROFILE IMAGE
                  Center(child: Icon(Icons.star_rate_outlined, size: 107)),

                  // WELCOME TEXT
                  const Text(
                    'World quest',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      fontFamily: "serif",
                    ),
                  ),

                  const Text('Sign up to start your journey!'),

                  // INPUT FIELDS
                  inputUserName(),
                  inputUserEmail(),
                  inputPass(),
                  inputConfirmPass(),

                  // SIGN UP BUTTON
                  ElevatedButton(
                    onPressed: () async {
                      // USERNAME VALIDATION
                      if (userName.text.trim().length < 3) {
                        showError(
                          context,
                          "Username must be at least 3 characters!",
                        );
                        return;
                      }

                      // EMAIL VALIDATION
                      if (!RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      ).hasMatch(emailCon.text.trim())) {
                        showError(context, "Invalid email!");
                        return;
                      }

                      // PASSWORD VALIDATION
                      if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$')
                          .hasMatch(passWordCon.text)) {
                        showError(
                          context,
                          "Password must contain 8 characters, uppercase, lowercase and a number!",
                        );
                        return;
                      }

                      // CONFIRM PASSWORD VALIDATION
                      if (passWordCon.text != confirmPassCon.text) {
                        showError(context, "Passwords do not match!");
                        return;
                      }
                      try {
                        await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                              email: emailCon.text.trim(),
                              password: passWordCon.text,
                            );
                        await FirebaseFirestore.instance
                            .collection('users')
                            .doc(FirebaseAuth.instance.currentUser!.uid)
                            .set({
                              'name': userName.text.trim(),
                            }, SetOptions(merge: true));

                        if (!context.mounted) return;
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MainProfile(),
                          ),
                        );
                      } on FirebaseAuthException catch (e) {
                        if (!context.mounted) return;
                        showError(context, authMessage(e));
                      } catch (e) {
                        if (!context.mounted) return;
                        showError(context, 'Something went wrong: $e');
                      }
                    },
                    child: const Text('Sign up'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignIn()),
                      );
                    },
                    child: const Text('sign in'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
