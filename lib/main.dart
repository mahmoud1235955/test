import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // تأكد من وجود المكتبة دي
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:localization/cubit/language_cubit.dart'; // تأكد من المسار
import 'package:localization/screens/start_screen.dart';

import 'generated/l10n.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LanguageCubit(),
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: Locale(
              state is ChangeLanguage && state.isArabic ? 'ar' : 'en',
            ),
            localizationsDelegates: [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            home: const StartScreen(),
          );
        },
      ),
    );
  }
}
