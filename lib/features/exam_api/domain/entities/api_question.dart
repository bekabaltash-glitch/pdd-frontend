/// Mirrors the backend's `QuestionResponse` schema exactly (option_a..d,
/// correct_answer as a letter). Kept separate from the mock `QuestionEntity`
/// (which uses an indexed answers list) since the shapes don't match and
/// forcing them into one model would be lossy in one direction or the other.
class ApiQuestion {
  final int id;
  final String textKk;
  final String textRu;
  final String optionAKk, optionBKk, optionCKk, optionDKk;
  final String optionARu, optionBRu, optionCRu, optionDRu;
  final String correctAnswer; // 'a' | 'b' | 'c' | 'd'
  final String category;
  final String? imageUrl;
  final String? explanationKk;
  final String? explanationRu;

  const ApiQuestion({
    required this.id,
    required this.textKk,
    required this.textRu,
    required this.optionAKk,
    required this.optionBKk,
    required this.optionCKk,
    required this.optionDKk,
    required this.optionARu,
    required this.optionBRu,
    required this.optionCRu,
    required this.optionDRu,
    required this.correctAnswer,
    required this.category,
    this.imageUrl,
    this.explanationKk,
    this.explanationRu,
  });

  List<String> optionsKk() => [optionAKk, optionBKk, optionCKk, optionDKk];
  List<String> optionsRu() => [optionARu, optionBRu, optionCRu, optionDRu];

  static const _letters = ['a', 'b', 'c', 'd'];
  int get correctIndex => _letters.indexOf(correctAnswer);
  static String letterForIndex(int i) => _letters[i];

  factory ApiQuestion.fromJson(Map<String, dynamic> json) => ApiQuestion(
        id: json['id'] as int,
        textKk: json['text_kz'] as String,
        textRu: json['text_ru'] as String,
        optionAKk: json['option_a_kz'] as String,
        optionBKk: json['option_b_kz'] as String,
        optionCKk: json['option_c_kz'] as String,
        optionDKk: json['option_d_kz'] as String,
        optionARu: json['option_a_ru'] as String,
        optionBRu: json['option_b_ru'] as String,
        optionCRu: json['option_c_ru'] as String,
        optionDRu: json['option_d_ru'] as String,
        correctAnswer: json['correct_answer'] as String,
        category: json['category'] as String,
        imageUrl: json['image_url'] as String?,
        explanationKk: json['explanation_kz'] as String?,
        explanationRu: json['explanation_ru'] as String?,
      );
}
