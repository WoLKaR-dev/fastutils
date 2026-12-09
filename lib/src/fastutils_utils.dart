import 'package:flutter/services.dart';
import 'package:csv/csv.dart';



/// Gets the list of words when passing a category and a language.
///
/// - [language] as the language code. Fallback to 'en' if language is not available
///
/// Returns the list of words with the following format:
/// ```
/// {
/// 'nouns' : ['noun', ...],
/// 'verbs' : ['verb', ...],
/// 'adjectives' : ['adjective', ...],
///
/// }
/// ```
Future<Map<String, List<String>>> loadUniqueWords(String language) async {
  language = language.toLowerCase();

  final verbsCsv = await rootBundle.loadString(
    'packages/fastutils/assets/data/verbs.csv',
  );
  final adjectivesCsv = await rootBundle.loadString(
    'packages/fastutils/assets/data/adjectives.csv',
  );
  final nounsCsv = await rootBundle.loadString(
    'packages/fastutils/assets/data/nouns.csv',
  );

  List<List<dynamic>> rawVerbs = csv.decode(verbsCsv);
  List<List<dynamic>> rawAdjectives = csv.decode(adjectivesCsv);
  List<List<dynamic>> rawNouns = csv.decode(nounsCsv);

  if (rawVerbs.first.contains(language)) {
    final index = rawVerbs.first.indexOf(language);

    final verbs = rawVerbs.map((l) => l[index]).toList().cast<String>();
    final adjectives =
        rawAdjectives.map((l) => l[index]).toList().cast<String>();
    final nouns = rawNouns.map((l) => l[index]).toList().cast<String>();

    verbs.removeAt(0);
    adjectives.removeAt(0);
    nouns.removeAt(0);

    return {'adjectives': adjectives, 'nouns': nouns, 'verbs': verbs};
  } else {
    final verbs = rawVerbs.map((l) => l.first).toList().cast<String>();
    final adjectives =
        rawAdjectives.map((l) => l.first).toList().cast<String>();
    final nouns = rawNouns.map((l) => l.first).toList().cast<String>();

    verbs.removeAt(0);
    adjectives.removeAt(0);
    nouns.removeAt(0);

    return {'adjectives': adjectives, 'nouns': nouns, 'verbs': verbs};
  }
}
