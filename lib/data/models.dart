class Question {
  final String id;
  final int level;
  final String questionEn;
  final String questionAm;
  final List<String> optionsEn;
  final List<String> optionsAm;
  final int correctIndex;
  final String explanationEn;
  final String explanationAm;
  final String sourceCitation;
  final String? sourceUrl;

  const Question({
    required this.id,
    required this.level,
    required this.questionEn,
    required this.questionAm,
    required this.optionsEn,
    required this.optionsAm,
    required this.correctIndex,
    required this.explanationEn,
    required this.explanationAm,
    required this.sourceCitation,
    required this.sourceUrl,
  });

  factory Question.fromJson(Map<String, dynamic> j) => Question(
        id: j['id'] as String,
        level: j['level'] as int,
        questionEn: j['question_en'] as String,
        questionAm: j['question_am'] as String,
        optionsEn: List<String>.from(j['options_en'] as List),
        optionsAm: List<String>.from(j['options_am'] as List),
        correctIndex: j['correct_index'] as int,
        explanationEn: j['explanation_en'] as String,
        explanationAm: j['explanation_am'] as String,
        sourceCitation: j['source_citation'] as String? ?? '',
        sourceUrl: j['source_url'] as String?,
      );
}
