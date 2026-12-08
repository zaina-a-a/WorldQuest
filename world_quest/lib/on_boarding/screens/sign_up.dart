import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/data/user_data.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';
import 'package:world_quest/on_boarding/screens/sign_in.dart';
import 'package:world_quest/features/profile/screens/profile_screen.dart';

import '../../core/theme/app_theme.dart';

// GLOBAL SCAFFOLD MESSENGER KEY
final GlobalKey<ScaffoldMessengerState> messengerKey =
    GlobalKey<ScaffoldMessengerState>();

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
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.mulberry),
      ),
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
void showError(String message) {
  messengerKey.currentState
    ?..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.mulberry,
        duration: const Duration(seconds: 3),
      ),
    );
}

// MAIN

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      scaffoldMessengerKey: messengerKey, // add this
      theme: AppTheme.lightTheme,
      home: Scaffold(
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
                    Center(
                      child: Icon(
                        Icons.star_rate_outlined,
                        size: 107,
                        color: AppColors.mulberry,
                      ),
                    ),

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
                      onPressed: () {
                        // USERNAME VALIDATION
                        if (userName.text.trim().length < 3) {
                          showError("Username must be at least 3 characters!");
                          return;
                        }

                        // EMAIL VALIDATION
                        if (!RegExp(
                          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                        ).hasMatch(emailCon.text.trim())) {
                          showError("Invalid email!");
                          return;
                        }

                        // PASSWORD VALIDATION
                        if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$')
                            .hasMatch(passWordCon.text)) {
                          showError(
                            "Password must contain 8 characters, uppercase, lowercase and a number!",
                          );
                          return;
                        }

                        // CONFIRM PASSWORD VALIDATION
                        if (passWordCon.text != confirmPassCon.text) {
                          showError("Passwords do not match!");
                          return;
                        }
                        UserInfo.userName = userName.text.trim();
                        UserInfo.email = emailCon.text.trim();
                        // NAVIGATE TO MAIN APP
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MainProfile(),
                          ),
                        );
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
      ),
    );
  }
}
