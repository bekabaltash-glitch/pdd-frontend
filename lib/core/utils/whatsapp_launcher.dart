import 'package:url_launcher/url_launcher.dart';
import '../constants/app_constants.dart';

abstract class WhatsappLauncher {
  WhatsappLauncher._();

  static Future<bool> sendPointsRequest({
    required String userId,
    required String userName,
    required int currentBalance,
    required int requestedPoints,
    required int priceTenge,
    int bonus = 0,
  }) async {
    final message = StringBuffer()
      ..writeln('Сәлеметсіз бе! PDD PRO балл сатып алу сұранысы.')
      ..writeln()
      ..writeln('👤 Пайдаланушы: $userName')
      ..writeln('🆔 ID: $userId')
      ..writeln('💰 Ағымдағы баланс: $currentBalance Жол балы')
      ..writeln('📦 Сұралған балл: $requestedPoints${bonus > 0 ? ' (+$bonus бонус)' : ''}')
      ..writeln('💵 Баға: $priceTenge ₸')
      ..writeln('🕐 Уақыт: ${DateTime.now()}');

    final url = Uri.parse(
      'https://wa.me/${AppConstants.whatsappAdminPhone}'
      '?text=${Uri.encodeComponent(message.toString())}',
    );

    return launchUrl(url, mode: LaunchMode.externalApplication);
  }
}
