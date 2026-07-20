import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'models.dart';

class QuestionRepo {
  final Map<String, List<Question>> _cache = {};

  Future<List<Question>> load(String fileName) async {
    if (_cache.containsKey(fileName)) return _cache[fileName]!;
    final raw = await rootBundle.loadString('assets/questions/$fileName');
    final j = jsonDecode(raw) as Map<String, dynamic>;
    final list = (j['questions'] as List)
        .map((e) => Question.fromJson(e as Map<String, dynamic>))
        .toList();
    _cache[fileName] = list;
    return list;
  }

  Future<List<Question>> levelQuestions(String fileName, int level, {int count = 10}) async {
    final all = await load(fileName);
    final inLevel = all.where((q) => q.level == level).toList();
    if (inLevel.length >= count) {
      inLevel.shuffle();
      return inLevel.take(count).toList();
    }
    final near = all.where((q) => (q.level - level).abs() <= 1).toList();
    near.shuffle();
    return near.take(count).toList();
  }
}
