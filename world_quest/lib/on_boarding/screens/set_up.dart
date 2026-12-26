import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/core/providers/profile_provider.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_palette.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/core/data/user_data.dart';
import 'package:world_quest/core/theme/theme_controller.dart';
import 'package:world_quest/core/theme/theme_picker.dart';
import 'package:world_quest/core/widgets/button_nav_bar.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';
import 'package:world_quest/features/profile/screens/profile_screen.dart';
import 'package:world_quest/features/profile/widgets/Menu/widgets/Lister.dart';
import 'package:world_quest/features/profile/widgets/profile_avatar.dart';
import 'package:world_quest/main.dart';
import 'package:world_quest/on_boarding/screens/sign_up.dart';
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
        borderSide: BorderSide(
          color: Color.fromARGB(255, 255, 0, 0), // Red color for error border),
        ),
      ),
    ),
  );
}

Widget inputUserMajor(BuildContext context) {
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

      inputDecorationTheme: AppTheme.dropdownInputTheme(context.palette),
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(
          Theme.of(context).colorScheme.surface,
        ),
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
    initialSelection: UserData.major.isEmpty ? null : UserData.major,
    onSelected: (value) => UserData.major = value ?? '',
  );
}

final TextEditingController userName = TextEditingController();

class SetUp extends StatefulWidget {
  const SetUp({super.key});

  @override
  State<SetUp> createState() => _SetUpState();
}

class _SetUpState extends State<SetUp> {
  late Map<String, bool> questPrefs;

  @override
  void initState() {
    super.initState();
    // Start the form with what is already saved.
    final profile = context.read<ProfileProvider>();
    userName.text = profile.name;
    UserData.major = profile.major;
    questPrefs = Map.of(profile.questPrefs);
    UserData.interests
      ..clear()
      ..addAll(profile.interests);
  }

  Widget _questSwitch(String key, String title, IconData icon) {
    return Lister(
      title,
      Icon(icon),
      value: questPrefs[key] ?? false,
      onChanged: (value) => setState(() => questPrefs[key] = value),
    );
  }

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
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppTheme.space12,
                children: [
                  Title(
                    color: Theme.of(context).colorScheme.primary,
                    child: Text(
                      "Your adventure,\nYour way",
                      style: AppTheme.handwrittenAccent(context.palette),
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
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                "Kitty selected -Tap to change",
                                style: GoogleFonts.aBeeZee(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface,
                                ),
                                overflow: TextOverflow.ellipsis, // shows "...",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  inputUserName(),
                  inputUserMajor(context),

                  SizedBox(height: AppTheme.space4),
                  Text(
                    "What sparks your curiosity?",
                    style: GoogleFonts.aBeeZee(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Interests(),
                  // 4. Clickable Menu Items
                  _questSwitch('major', 'Major quests', Icons.book_outlined),
                  _questSwitch('interest', 'Interest quests', Icons.face),
                  _questSwitch('general', 'General quests', Icons.hub_rounded),
                  ListTile(
                    leading: const Icon(Icons.palette_outlined),
                    title: const Text('Theme'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => showThemePicker(context, themeController),
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () async {
                        try {
                          await context.read<ProfileProvider>().save(
                            name: userName.text,
                            major: UserData.major,
                            questPrefs: questPrefs,
                            interests: UserData.interests.toList(),
                          );
                          if (!context.mounted) return;
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MainProfile(),
                            ),
                          );
                        } catch (e) {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Could not save. Are you signed in?',
                              ),
                            ),
                          );
                        }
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
    );
  }
}
