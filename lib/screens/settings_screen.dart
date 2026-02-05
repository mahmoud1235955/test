import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localization/cubit/language_cubit.dart';
import 'package:localization/generated/l10n.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text(S.of(context).settings_screen_title)),
          body: Center(
            child: Column(
              children: [
                Text(S.of(context).change_language_description),
                IconButton(
                  onPressed: () {
                    context.read<LanguageCubit>().toggleLanguage();
                  },
                  icon: Icon(Icons.language),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
