import 'package:hive/hive.dart';

import '../models/word.dart';

class VocabularyLocalDatasource {
  final Box<Word> wordBox;

  VocabularyLocalDatasource(this.wordBox);

  Future<void> insertWords(List<Word> words) async {
    await wordBox.addAll(words);
  }

  List<Word> getWordsByLesson(int lesson) {
    return wordBox.values.where((w) => w.lessonId == lesson).toList();
  }
}
