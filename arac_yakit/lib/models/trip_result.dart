import 'city.dart';

class TripResult {
  final City origin;
  final City destination;
  final double distance; // km
  final double estimatedTime; // hours
  final double totalCost; // TL
  final double fuelNeeded; // liters
  final double fuelConsumption; // L/100km (for display)
  final double fuelPrice; // TL/L (for display)

  const TripResult({
    required this.origin,
    required this.destination,
    required this.distance,
    required this.estimatedTime,
    required this.totalCost,
    required this.fuelNeeded,
    required this.fuelConsumption,
    required this.fuelPrice,
  });

  String get formattedTime {
    final hours = estimatedTime.floor();
    final minutes = ((estimatedTime - hours) * 60).round();
    return '$hours sa $minutes dk';
  }

  String get formattedDistance => '${distance.toStringAsFixed(0)} km';

  String get formattedCost =>
      '₺${totalCost.toStringAsFixed(2).replaceAll('.', ',')}';

  String get formattedFuelNeeded =>
      '${fuelNeeded.toStringAsFixed(2).replaceAll('.', ',')} lt';
}
