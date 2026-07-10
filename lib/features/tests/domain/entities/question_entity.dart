class AnswerEntity {
  final int id;
  final String textKk;
  final String textRu;

  const AnswerEntity({
    required this.id,
    required this.textKk,
    required this.textRu,
  });
}

class QuestionEntity {
  final String id;
  final String categoryId;
  final String textKk;
  final String textRu;
  final String? imageUrl;
  final List<AnswerEntity> answers;
  final int correctIndex;
  final String explanationKk;
  final String explanationRu;

  const QuestionEntity({
    required this.id,
    required this.categoryId,
    required this.textKk,
    required this.textRu,
    this.imageUrl,
    required this.answers,
    required this.correctIndex,
  this.explanationKk = '',
    this.explanationRu = '',
  });
}
