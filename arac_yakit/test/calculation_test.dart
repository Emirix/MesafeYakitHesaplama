import 'package:flutter_test/flutter_test.dart';
import 'package:arac_yakit/services/trip_calculation_service.dart';
import 'package:arac_yakit/services/city_repository.dart';
import 'package:arac_yakit/services/distance_service.dart';
import 'package:arac_yakit/models/trip_input.dart';

void main() {
  group('Trip Calculation Tests', () {
    final calculationService = TripCalculationService();
    final cityRepository = CityRepository();
    final distanceService = DistanceService();

    test('Calculate Istanbul to Ankara trip cost', () {
      final istanbul = cityRepository.getCityByName('İstanbul');
      final ankara = cityRepository.getCityByName('Ankara');

      expect(istanbul, isNotNull);
      expect(ankara, isNotNull);

      final distance = distanceService.getDistance(istanbul!, ankara!);
      expect(distance, 450.0);

      final input = TripInput(
        origin: istanbul,
        destination: ankara,
        fuelConsumption: 7.0,
        fuelPrice: 40.50,
      );

      final result = calculationService.calculateTrip(input);

      expect(result, isNotNull);
      expect(result!.distance, 450.0);
      expect(result.fuelNeeded, 31.5); // (450 / 100) * 7.0
      expect(result.totalCost, 1275.75); // 31.5 * 40.50
      expect(result.estimatedTime, 4.5); // 450 / 100
    });

    test('Calculate same city returns zero cost', () {
      final istanbul = cityRepository.getCityByName('İstanbul');

      final input = TripInput(
        origin: istanbul!,
        destination: istanbul,
        fuelConsumption: 7.0,
        fuelPrice: 40.50,
      );

      final result = calculationService.calculateTrip(input);

      expect(result, isNotNull);
      expect(result!.distance, 0.0);
      expect(result.totalCost, 0.0);
    });

    test('Validate fuel consumption', () {
      expect(TripCalculationService.validateFuelConsumption('7.5'), isNull);
      expect(TripCalculationService.validateFuelConsumption(''), isNotNull);
      expect(TripCalculationService.validateFuelConsumption('-5'), isNotNull);
      expect(TripCalculationService.validateFuelConsumption('100'), isNotNull);
    });

    test('Validate fuel price', () {
      expect(TripCalculationService.validateFuelPrice('42.50'), isNull);
      expect(TripCalculationService.validateFuelPrice(''), isNotNull);
      expect(TripCalculationService.validateFuelPrice('-10'), isNotNull);
      expect(TripCalculationService.validateFuelPrice('500'), isNotNull);
    });
  });

  group('City Repository Tests', () {
    final repository = CityRepository();

    test('Get all cities returns 81 provinces', () {
      final cities = repository.getAllCities();
      expect(cities.length, 81);
    });

    test('Cities are sorted alphabetically', () {
      final cities = repository.getAllCities();
      expect(cities.first.name, 'Adana');
    });

    test('Get city by code', () {
      final istanbul = repository.getCityByCode('34');
      expect(istanbul, isNotNull);
      expect(istanbul!.name, 'İstanbul');
    });

    test('Get city by name', () {
      final ankara = repository.getCityByName('Ankara');
      expect(ankara, isNotNull);
      expect(ankara!.code, '06');
    });
  });

  group('Distance Service Tests', () {
    final service = DistanceService();
    final repository = CityRepository();

    test('Get distance Istanbul to Ankara', () {
      final istanbul = repository.getCityByCode('34')!;
      final ankara = repository.getCityByCode('06')!;

      final distance = service.getDistance(istanbul, ankara);
      expect(distance, 450.0);
    });

    test('Distance is bidirectional', () {
      final istanbul = repository.getCityByCode('34')!;
      final izmir = repository.getCityByCode('35')!;

      final distance1 = service.getDistance(istanbul, izmir);
      final distance2 = service.getDistance(izmir, istanbul);

      expect(distance1, distance2);
    });

    test('Same city returns zero distance', () {
      final istanbul = repository.getCityByCode('34')!;

      final distance = service.getDistance(istanbul, istanbul);
      expect(distance, 0.0);
    });
  });
}
