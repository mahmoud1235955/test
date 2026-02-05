import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(ChangeLanguage(isArabic: true));
  void toggleLanguage() {
    if (state is ChangeLanguage) {
      final currentState = state as ChangeLanguage;
      emit(ChangeLanguage(isArabic: !currentState.isArabic));
    }
  }
}
