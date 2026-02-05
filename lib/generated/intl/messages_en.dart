// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(date, time) => "Date: ${date} Time: ${time}";

  static String m1(date) => "Custom date format: ${date}";

  static String m2(gender) =>
      "${Intl.gender(gender, female: 'Hi woman!', male: 'Hi man!', other: 'Hi there!')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "change_language_description": MessageLookupByLibrary.simpleMessage(
      "Choose the language for the app interface",
    ),
    "change_language_discription": MessageLookupByLibrary.simpleMessage(
      "Select your preferred language",
    ),
    "commonCurrentDateTime": m0,
    "commonCustomDateFormat": m1,
    "pageHomeWelcomeGender": m2,
    "settings_screen_title": MessageLookupByLibrary.simpleMessage("Settings"),
    "start_screen_title": MessageLookupByLibrary.simpleMessage(
      "Welcome to the Localization App",
    ),
  };
}
