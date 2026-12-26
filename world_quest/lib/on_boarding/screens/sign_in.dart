import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:world_quest/on_boarding/screens/set_up.dart';
import 'package:world_quest/on_boarding/screens/sign_up.dart';
import 'package:world_quest/features/profile/screens/profile_screen.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';
import 'package:flutter/foundation.dart';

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
    decoration: InputDecoration(
      hintText: 'Enter your password',
      labelText: 'Password',
      filled: true,
    ),
  );
}

// CONTROLLERS
//final TextEditingController emailCon = TextEditingController();
//final TextEditingController passWordCon = TextEditingController();
// CONTROLLERS (test values are filled in only in debug builds)
final TextEditingController emailCon = TextEditingController(
  text: kDebugMode ? 'testone@gmail.com' : '',
);
final TextEditingController passWordCon = TextEditingController(
  text: kDebugMode ? 'testone12345678@' : '',
);

class SignIn extends StatelessWidget {
  const SignIn({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(15),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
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

                  const Text('Sign in to continue your journey'),

                  // INPUT FIELDS
                  inputUserEmail(),
                  inputPass(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    spacing: 10,
                    children: [
                      ElevatedButton(
                        onPressed: () async {
                          try {
                            await FirebaseAuth.instance
                                .signInWithEmailAndPassword(
                                  email: emailCon.text.trim(),
                                  password: passWordCon.text,
                                );
                            if (!context.mounted) return;
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MainProfile(),
                              ),
                            );
                          } catch (e) {
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(e.toString())),
                            );
                          }
                        },
                        child: const Text(
                          'Sign in',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // INTEREST BUTTON
                      OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SetUp()),
                          );
                        },
                        child: const Text('Explore'),
                      ),
                    ],
                  ),
                  // SIGN IN BUTTON

                  // FORGOT PASSWORD
                  TextButton(
                    onPressed: () async {
                      String message =
                          'If that email has an account, a reset link was sent.';
                      try {
                        await FirebaseAuth.instance.sendPasswordResetEmail(
                          email: emailCon.text.trim(),
                        );
                      } catch (e) {
                        message = e.toString();
                      }
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(message)));
                    },
                    child: const Text('Forgot my password?'),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUp()),
                      );
                    },
                    child: const Text('sign up'),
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
