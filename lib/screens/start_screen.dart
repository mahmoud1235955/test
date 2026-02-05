import 'package:flutter/material.dart';
import 'package:localization/generated/l10n.dart';
import 'package:localization/screens/settings_screen.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).start_screen_title)),
      body: Center(
        child: Column(
          children: [
            Text(S.of(context).change_language_discription),
            Text(S.of(context).pageHomeWelcomeGender('male')),
            Text(
              S
                  .of(context)
                  .commonCurrentDateTime(DateTime.now(), DateTime.now()),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SettingsScreen()),
          );
        },

        child: Icon(Icons.settings),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
