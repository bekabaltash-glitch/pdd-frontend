enum AppErrorType {
  network,
  validation,
  auth,
  insufficientPoints,
  notFound,
  unknown,
}

class AppException implements Exception {
  final AppErrorType type;
  final String messageKey; // localization key, resolved in UI layer
  final Object? cause;

  const AppException({
    required this.type,
    required this.messageKey,
    this.cause,
  });

  factory AppException.network() => const AppException(
        type: AppErrorType.network,
        messageKey: 'errorNoInternet',
      );

  factory AppException.validation(String key) => AppException(
        type: AppErrorType.validation,
        messageKey: key,
      );

  factory AppException.auth() => const AppException(
        type: AppErrorType.auth,
        messageKey: 'errorAuthFailed',
      );

  factory AppException.insufficientPoints() => const AppException(
        type: AppErrorType.insufficientPoints,
        messageKey: 'errorInsufficientPoints',
      );

  factory AppException.unknown([Object? cause]) => AppException(
        type: AppErrorType.unknown,
        messageKey: 'errorGeneric',
        cause: cause,
      );

  @override
  String toString() => 'AppException($type, $messageKey)';
}
