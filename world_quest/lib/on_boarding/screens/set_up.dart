import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/core/data/user_data.dart';
import 'package:world_quest/core/widgets/button_nav_bar.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';
import 'package:world_quest/features/profile/screens/profile_screen.dart';
import 'package:world_quest/features/profile/widgets/Menu/widgets/Lister.dart';
import 'package:world_quest/features/profile/widgets/profile_avatar.dart';
import 'package:world_quest/on_boarding/widgets/Intrests.dart';

// USERNAME INPUT
Widget inputUserName() {
  return TextField(
    controller: userName,
    keyboardType: TextInputType.name,
    decoration: InputDecoration(
      hintText: 'Enter your Username',
      labelText: 'Display name',
      filled: true,

      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.mulberry),
      ),
    ),
  );
}

Widget inputUserMajor() {
  final majors = [
    'Computer Science',
    'Software Engineering',
    'Information Technology',
    'Artificial Intelligence',
    'Data Science',
    'Cybersecurity',
    'Medicine',
    'Dentistry',
    'Pharmacy',
    'Nursing',
    'Civil Engineering',
    'Mechanical Engineering',
    'Electrical Engineering',
    'Architecture',
    'Business Administration',
    'Accounting',
    'Finance',
    'Marketing',
    'Law',
    'Psychology',
    'Graphic Design',
    'Interior Design',
    'English Literature',
    'Education',
  ];
  Widget appDropdown({
    required String hint,
    required List<String> options,
    required ValueChanged<String?> onSelected,
    String? initialSelection,
  }) {
    return DropdownMenu<String>(
      width: double.infinity,
      initialSelection: initialSelection,
      hintText: hint,

      inputDecorationTheme: AppTheme.dropdownInputTheme,
      menuStyle: const MenuStyle(
        backgroundColor: WidgetStatePropertyAll(AppColors.champagne),
      ),

      dropdownMenuEntries: options.map((option) {
        return DropdownMenuEntry<String>(value: option, label: option);
      }).toList(),

      onSelected: onSelected,
    );
  }

  return appDropdown(
    hint: 'Select your major',
    options: majors,
    onSelected: (value) => UserInfo.major = value ?? '',
  );
}

final TextEditingController userName = TextEditingController();

class SetUp extends StatelessWidget {
  const SetUp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      home: Scaffold(
        body: GradientBackground(
          child: SafeArea(
            child: SingleChildScrollView(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppTheme.space12,
                  children: [
                    Title(
                      color: AppColors.mulberry,
                      child: Text(
                        "Your adventure,\nYour way",
                        style: AppTheme.handwrittenAccent,
                      ),
                    ),
                    Row(
                      spacing: AppTheme.space12,
                      children: [
                        ProfileAvatar(borderWidth: 2, size: 62, padding: 4),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Meet your trail companion!",
                                style: GoogleFonts.aBeeZee(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.mutedPlum,
                                ),
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "Kitty selected -Tap to change",
                                  style: GoogleFonts.aBeeZee(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w300,
                                    color: AppColors.mutedPlum,
                                  ),
                                  overflow:
                                      TextOverflow.ellipsis, // shows "...",
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    inputUserName(),
                    inputUserMajor(),

                    SizedBox(height: AppTheme.space4),
                    Text(
                      "What sparks your curiosity?",
                      style: GoogleFonts.aBeeZee(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.mutedPlum,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Interests(),
                    // 4. Clickable Menu Items
                    Lister("Major quests", Icon(Icons.book_outlined)),
                    Lister("Intrest quests", Icon(Icons.face)),
                    Lister("General quests", Icon(Icons.hub_rounded)),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          UserInfo.profileName = userName.text;
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MainProfile(),
                            ),
                          );
                        },
                        child: Text("Let's explore"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: ButtonNavBar(currentIndex: 3),
      ),
    );
  }
}
