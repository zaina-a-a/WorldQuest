import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/on_boarding/screens/set_up.dart';
import 'package:world_quest/on_boarding/screens/sign_up.dart';
import 'package:world_quest/features/profile/screens/profile_screen.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';

// USERNAME INPUT
Widget inputUserName() {
  return TextField(
    controller: userName,
    keyboardType: TextInputType.name,
    decoration: InputDecoration(
      hintText: 'Enter your username',
      labelText: 'Username',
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
final TextEditingController userName = TextEditingController();
final TextEditingController passWordCon = TextEditingController();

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

                  const Text('Sign in to continue your journey'),

                  // INPUT FIELDS
                  inputUserName(),
                  inputPass(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    spacing: 10,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          print(userName.text);
                          if (passWordCon.text.length < 8) {
                            print("Password is too short!");
                            return;
                          }
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MainProfile(),
                            ),
                          );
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
                    onPressed: () {
                      print("HELLO");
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
