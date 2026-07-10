import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/api_question.dart';
import '../../domain/entities/exam_result.dart';

class ExamStartResult {
  final int examId;
  final List<ApiQuestion> questions;
  final int timeLimitMinutes;

  const ExamStartResult({
    required this.examId,
    required this.questions,
    required this.timeLimitMinutes,
  });
}

class ApiExamRepository {
  final ApiClient api;

  ApiExamRepository(this.api);

  Future<ExamStartResult> start() {
    return api.post<ExamStartResult>(
      ApiConstants.examStart,
      (data) => ExamStartResult(
        examId: data['exam_id'] as int,
        questions: (data['questions'] as List)
            .map((q) => ApiQuestion.fromJson(q as Map<String, dynamic>))
            .toList(),
        timeLimitMinutes: data['time_limit_minutes'] as int,
      ),
    );
  }

  /// [answers] maps questionId (as string) -> selected letter ('a'..'d').
  Future<ExamResult> submit({
    required int examId,
    required Map<String, String> answers,
  }) {
    return api.post<ExamResult>(
      ApiConstants.examSubmit,
      (data) => ExamResult.fromJson(data as Map<String, dynamic>),
      body: {'exam_id': examId, 'answers': answers},
    );
  }
}
