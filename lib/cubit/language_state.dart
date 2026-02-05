part of 'language_cubit.dart';

@immutable
sealed class LanguageState {}

class ChangeLanguage extends LanguageState {
  final bool isArabic;
  ChangeLanguage({required this.isArabic});
}
