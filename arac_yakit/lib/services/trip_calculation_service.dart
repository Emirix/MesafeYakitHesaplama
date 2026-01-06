import '../models/trip_input.dart';
import '../models/trip_result.dart';
import 'distance_service.dart';

class TripCalculationService {
  final DistanceService _distanceService = DistanceService();

  /// Calculates trip cost and details
  /// Formula: totalCost = (distance / 100) × fuelConsumption × fuelPrice
  TripResult? calculateTrip(TripInput input) {
    // Validate inputs
    if (!_validateInput(input)) {
      return null;
    }

    // Get distance
    final distance =
        _distanceService.getDistance(input.origin, input.destination);
    if (distance == null) {
      return null;
    }

    // Calculate fuel needed (liters)
    final fuelNeeded = (distance / 100) * input.fuelConsumption;

    // Calculate total cost (TL)
    final totalCost = fuelNeeded * input.fuelPrice;

    // Calculate estimated time (hours) - assuming 100 km/h average speed
    final estimatedTime = distance / 100.0;

    return TripResult(
      origin: input.origin,
      destination: input.destination,
      distance: distance,
      estimatedTime: estimatedTime,
      totalCost: totalCost,
      fuelNeeded: fuelNeeded,
      fuelConsumption: input.fuelConsumption,
      fuelPrice: input.fuelPrice,
    );
  }

  /// Validates trip input parameters
  bool _validateInput(TripInput input) {
    // Fuel consumption must be positive and reasonable (1-50 L/100km)
    if (input.fuelConsumption <= 0 || input.fuelConsumption > 50) {
      return false;
    }

    // Fuel price must be positive and reasonable (1-200 TL/L)
    if (input.fuelPrice <= 0 || input.fuelPrice > 200) {
      return false;
    }

    return true;
  }

  /// Validates individual input values before calculation
  static String? validateFuelConsumption(String? value) {
    if (value == null || value.isEmpty) {
      return 'Yakıt tüketimi gerekli';
    }

    final consumption = double.tryParse(value.replaceAll(',', '.'));
    if (consumption == null) {
      return 'Geçerli bir sayı girin';
    }

    if (consumption <= 0) {
      return 'Pozitif bir değer girin';
    }

    if (consumption > 50) {
      return 'Çok yüksek bir değer';
    }

    return null;
  }

  /// Validates fuel price input
  static String? validateFuelPrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Yakıt fiyatı gerekli';
    }

    final price = double.tryParse(value.replaceAll(',', '.'));
    if (price == null) {
      return 'Geçerli bir sayı girin';
    }

    if (price <= 0) {
      return 'Pozitif bir değer girin';
    }

    if (price > 200) {
      return 'Çok yüksek bir değer';
    }

    return null;
  }
}
