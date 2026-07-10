class UserEntity {
  final String id;
  final String name;
  final String surname;
  final String? email;
  final String? phone;
  final DateTime? birthDate;
  final String? gender; // 'male' | 'female' | null
  final bool isGuest;
  final int pointsBalance;
  final String language; // 'kk' | 'ru'
  final String theme; // 'light' | 'dark' | 'system'
  final String? avatarPath;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.name,
    this.surname = '',
    this.email,
    this.phone,
    this.birthDate,
    this.gender,
    required this.isGuest,
    required this.pointsBalance,
    required this.language,
    required this.theme,
    this.avatarPath,
    required this.createdAt,
  });

  String get fullName => [name, surname].where((s) => s.isNotEmpty).join(' ');

  UserEntity copyWith({
    String? id,
    String? name,
    String? surname,
    String? email,
    String? phone,
    DateTime? birthDate,
    String? gender,
    bool? isGuest,
    int? pointsBalance,
    String? language,
    String? theme,
    String? avatarPath,
    DateTime? createdAt,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      surname: surname ?? this.surname,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      isGuest: isGuest ?? this.isGuest,
      pointsBalance: pointsBalance ?? this.pointsBalance,
      language: language ?? this.language,
      theme: theme ?? this.theme,
      avatarPath: avatarPath ?? this.avatarPath,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
