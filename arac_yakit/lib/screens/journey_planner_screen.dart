import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../models/city.dart';
import '../models/trip_input.dart';
import '../services/city_repository.dart';
import '../services/trip_calculation_service.dart';
import '../theme/app_theme.dart';
import 'journey_results_screen.dart';

class JourneyPlannerScreen extends StatefulWidget {
  const JourneyPlannerScreen({super.key});

  @override
  State<JourneyPlannerScreen> createState() => _JourneyPlannerScreenState();
}

class _JourneyPlannerScreenState extends State<JourneyPlannerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cityRepository = CityRepository();
  final _calculationService = TripCalculationService();

  final _fuelConsumptionController = TextEditingController();
  final _fuelPriceController = TextEditingController();

  City? _selectedOrigin;
  City? _selectedDestination;
  List<City> _cities = [];

  @override
  void initState() {
    super.initState();
    _cities = _cityRepository.getAllCities();
  }

  @override
  void dispose() {
    _fuelConsumptionController.dispose();
    _fuelPriceController.dispose();
    super.dispose();
  }

  void _calculateCost() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedOrigin == null || _selectedDestination == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lütfen başlangıç ve varış noktalarını seçin'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final input = TripInput(
      origin: _selectedOrigin!,
      destination: _selectedDestination!,
      fuelConsumption: double.parse(
        _fuelConsumptionController.text.replaceAll(',', '.'),
      ),
      fuelPrice: double.parse(
        _fuelPriceController.text.replaceAll(',', '.'),
      ),
    );

    final result = _calculationService.calculateTrip(input);

    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Hesaplama yapılamadı. Lütfen değerleri kontrol edin.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Add haptic feedback
    HapticFeedback.mediumImpact();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => JourneyResultsScreen(result: result),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Hero section with map background
                      _buildHeroSection(),
                      const SizedBox(height: 24),

                      // Route selection card
                      _buildRouteSelectionCard(),
                      const SizedBox(height: 20),

                      // Vehicle info card
                      _buildVehicleInfoCard(),
                      const SizedBox(height: 80), // Space for bottom button
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActionBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Icon(
            Symbols.route,
            color: AppTheme.primaryBlue,
            size: 28,
          ),
          const SizedBox(width: 12),
          Text(
            'Yolculuk Planlayıcı',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage('assets/images/map_hero.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              AppTheme.backgroundDark.withOpacity(0.8),
            ],
          ),
        ),
        padding: const EdgeInsets.all(24),
        alignment: Alignment.bottomLeft,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Yolculuğunuzu Planlayın',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Yakıt maliyetinizi anında hesaplayın',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteSelectionCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rota Seçimi',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),

            // Origin and Destination with connector
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Connector line
                Column(
                  children: [
                    Icon(
                      Symbols.trip_origin,
                      color: AppTheme.primaryBlue,
                      size: 24,
                    ),
                    Container(
                      width: 2,
                      height: 40,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(
                            color: AppTheme.textSecondary,
                            width: 2,
                            style: BorderStyle.solid,
                          ),
                        ),
                      ),
                      child: CustomPaint(
                        painter: DashedLinePainter(),
                      ),
                    ),
                    Icon(
                      Symbols.location_on,
                      color: AppTheme.successGreen,
                      size: 24,
                    ),
                  ],
                ),
                const SizedBox(width: 16),

                // Dropdowns
                Expanded(
                  child: Column(
                    children: [
                      _buildCityDropdown(
                        label: 'Nereden',
                        value: _selectedOrigin,
                        onChanged: (city) =>
                            setState(() => _selectedOrigin = city),
                      ),
                      const SizedBox(height: 16),
                      _buildCityDropdown(
                        label: 'Nereye',
                        value: _selectedDestination,
                        onChanged: (city) =>
                            setState(() => _selectedDestination = city),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCityDropdown({
    required String label,
    required City? value,
    required ValueChanged<City?> onChanged,
  }) {
    return DropdownButtonFormField<City>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: AppTheme.textSecondary),
      ),
      dropdownColor: AppTheme.inputDark,
      items: _cities.map((city) {
        return DropdownMenuItem(
          value: city,
          child: Text(
            city.name,
            style: const TextStyle(color: AppTheme.textPrimary),
          ),
        );
      }).toList(),
      onChanged: (city) {
        HapticFeedback.selectionClick();
        onChanged(city);
      },
      validator: (value) {
        if (value == null) {
          return 'Lütfen bir şehir seçin';
        }
        return null;
      },
    );
  }

  Widget _buildVehicleInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Araç Bilgileri',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _fuelConsumptionController,
                    decoration: InputDecoration(
                      labelText: 'Yakıt Tüketimi',
                      hintText: '6.5',
                      suffixText: 'lt/100km',
                      prefixIcon: Icon(
                        Symbols.local_gas_station,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    validator: TripCalculationService.validateFuelConsumption,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _fuelPriceController,
                    decoration: InputDecoration(
                      labelText: 'Yakıt Fiyatı',
                      hintText: '42.50',
                      suffixText: '₺/lt',
                      prefixIcon: Icon(
                        Symbols.currency_lira,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    validator: TripCalculationService.validateFuelPrice,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActionBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: ElevatedButton(
          onPressed: _calculateCost,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 18),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Symbols.calculate),
              const SizedBox(width: 8),
              Text(
                'Maliyet Hesapla',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom painter for dashed line
class DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.textSecondary
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashHeight = 4.0;
    const dashSpace = 4.0;
    double startY = 0;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
