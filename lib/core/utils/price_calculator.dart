import '../constants/app_constants.dart';

abstract class PriceCalculator {
  PriceCalculator._();

  /// price = points * 5.0 ₸/point, rounded up to nearest 100 ₸
  static int calculatePrice(int points) {
    final raw = points * AppConstants.pricePerPoint;
    return ((raw) / 100).ceil() * 100;
  }
}
