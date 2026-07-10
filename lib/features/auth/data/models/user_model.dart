import 'dart:convert';
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    super.surname,
    super.email,
    super.phone,
    super.birthDate,
    super.gender,
    required super.isGuest,
    required super.pointsBalance,
    required super.language,
    required super.theme,
    super.avatarPath,
    required super.createdAt,
    this.passwordHash,
    this.score = 0,
    this.examsTaken = 0,
  });

  final String? passwordHash;
  final int score;
  final int examsTaken;

  factory UserModel.fromEntity(UserEntity e, {String? passwordHash}) {
    return UserModel(
      id: e.id,
      name: e.name,
      surname: e.surname,
      email: e.email,
      phone: e.phone,
      birthDate: e.birthDate,
      gender: e.gender,
      isGuest: e.isGuest,
      pointsBalance: e.pointsBalance,
      language: e.language,
      theme: e.theme,
      avatarPath: e.avatarPath,
      createdAt: e.createdAt,
      passwordHash: passwordHash,
    );
  }

  /// Parses the shape returned by the real FastAPI backend's
  /// `UserOut` schema: {id, phone_number, name, score, exams_taken, points_balance}
  factory UserModel.fromApiJson(Map<String, dynamic> json) => UserModel(
        id: json['id'].toString(),
        name: json['name'] as String? ?? '',
        phone: json['phone_number'] as String?,
        isGuest: false,
        pointsBalance: json['points_balance'] as int? ?? 0,
        language: 'kk',
        theme: 'system',
        createdAt: DateTime.now(),
        score: json['score'] as int? ?? 0,
        examsTaken: json['exams_taken'] as int? ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'surname': surname,
        'email': email,
        'phone': phone,
        'birthDate': birthDate?.toIso8601String(),
        'gender': gender,
        'isGuest': isGuest,
        'pointsBalance': pointsBalance,
        'language': language,
        'theme': theme,
        'avatarPath': avatarPath,
        'createdAt': createdAt.toIso8601String(),
        'passwordHash': passwordHash,
        'score': score,
        'examsTaken': examsTaken,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        name: json['name'] as String,
        surname: json['surname'] as String? ?? '',
        email: json['email'] as String?,
        phone: json['phone'] as String?,
        birthDate: json['birthDate'] != null
            ? DateTime.parse(json['birthDate'] as String)
            : null,
        gender: json['gender'] as String?,
        isGuest: json['isGuest'] as bool? ?? false,
        pointsBalance: json['pointsBalance'] as int? ?? 0,
        language: json['language'] as String? ?? 'kk',
        theme: json['theme'] as String? ?? 'system',
        avatarPath: json['avatarPath'] as String?,
        createdAt: DateTime.parse(json['createdAt'] as String),
        passwordHash: json['passwordHash'] as String?,
        score: json['score'] as int? ?? 0,
        examsTaken: json['examsTaken'] as int? ?? 0,
      );

  static String encode(UserModel model) => jsonEncode(model.toJson());
  static UserModel decode(String source) =>
      UserModel.fromJson(jsonDecode(source) as Map<String, dynamic>);
}
