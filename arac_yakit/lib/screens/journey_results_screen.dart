import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:intl/intl.dart';
import '../models/trip_result.dart';
import '../theme/app_theme.dart';

class JourneyResultsScreen extends StatelessWidget {
  final TripResult result;

  const JourneyResultsScreen({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(context),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Route summary
                    _buildRouteSummary(context),
                    const SizedBox(height: 20),

                    // Route visualization card
                    _buildRouteVisualization(context),
                    const SizedBox(height: 20),

                    // Cost hero section
                    _buildCostHeroSection(context),
                    const SizedBox(height: 20),

                    // Calculation details
                    _buildCalculationDetails(context),
                    const SizedBox(height: 100), // Space for bottom buttons
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActionButtons(context),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Symbols.arrow_back),
            color: AppTheme.textPrimary,
          ),
          const SizedBox(width: 8),
          Text(
            'Yolculuk Sonuçları',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const Spacer(),
          IconButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              _shareResults(context);
            },
            icon: const Icon(Symbols.share),
            color: AppTheme.primaryBlue,
          ),
        ],
      ),
    );
  }

  Widget _buildRouteSummary(BuildContext context) {
    final now = DateTime.now();
    final formatter = DateFormat('d MMMM yyyy, HH:mm', 'tr_TR');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              result.origin.name,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(width: 12),
            Icon(
              Symbols.arrow_forward,
              color: AppTheme.primaryBlue,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              result.destination.name,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          formatter.format(now),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildRouteVisualization(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage('assets/images/map_route.png'),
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
              AppTheme.backgroundDark.withOpacity(0.9),
            ],
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  context,
                  icon: Symbols.route,
                  label: 'Mesafe',
                  value: result.formattedDistance,
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppTheme.dividerColor,
                ),
                _buildStatItem(
                  context,
                  icon: Symbols.schedule,
                  label: 'Süre',
                  value: result.formattedTime,
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppTheme.dividerColor,
                ),
                _buildStatItem(
                  context,
                  icon: Symbols.directions_car,
                  label: 'Araç',
                  value: 'Otomobil',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.primaryBlue, size: 20),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 12,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 14,
              ),
        ),
      ],
    );
  }

  Widget _buildCostHeroSection(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppTheme.surfaceDarkAlt,
        boxShadow: AppTheme.glowShadow,
      ),
      padding: const EdgeInsets.all(28),
      child: Column(
        children: [
          // Economical badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.successGreen.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.successGreen.withOpacity(0.5),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Symbols.trending_down,
                  color: AppTheme.successGreen,
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  'Tasarruflu Rota',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.successGreen,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Cost label
          Text(
            'Tahmini Yakıt Maliyeti',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),

          // Cost amount
          Text(
            result.formattedCost,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: AppTheme.primaryBlue,
                  fontSize: 56,
                ),
          ),
          const SizedBox(height: 8),

          // Fuel needed
          Text(
            '${result.formattedFuelNeeded} yakıt gerekli',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildCalculationDetails(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hesaplama Detayları',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            _buildDetailRow(
              context,
              icon: Symbols.local_gas_station,
              label: 'Yakıt Tüketimi',
              value:
                  '${result.fuelConsumption.toStringAsFixed(1).replaceAll('.', ',')} lt/100km',
            ),
            const Divider(height: 32, color: AppTheme.dividerColor),
            _buildDetailRow(
              context,
              icon: Symbols.currency_lira,
              label: 'Birim Fiyat',
              value:
                  '${result.fuelPrice.toStringAsFixed(2).replaceAll('.', ',')} ₺/lt',
            ),
            const Divider(height: 32, color: AppTheme.dividerColor),
            _buildDetailRow(
              context,
              icon: Symbols.oil_barrel,
              label: 'Yakıt Tipi',
              value: 'Benzin',
            ),
            const Divider(height: 32, color: AppTheme.dividerColor),
            _buildDetailRow(
              context,
              icon: Symbols.route,
              label: 'Rota Tipi',
              value: 'En Kısa',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppTheme.primaryBlue,
          size: 24,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }

  Widget _buildBottomActionButtons(BuildContext context) {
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
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  _shareResults(context);
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: AppTheme.primaryBlue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Symbols.share, color: AppTheme.primaryBlue),
                    const SizedBox(width: 8),
                    Text(
                      'Paylaş',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppTheme.primaryBlue,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Symbols.add),
                    const SizedBox(width: 8),
                    Text(
                      'Yeni Hesaplama',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _shareResults(BuildContext context) {
    final shareText = '''
🚗 Yolculuk Özeti

📍 ${result.origin.name} → ${result.destination.name}
📏 Mesafe: ${result.formattedDistance}
⏱️ Süre: ${result.formattedTime}
💰 Maliyet: ${result.formattedCost}
⛽ Yakıt: ${result.formattedFuelNeeded}

Araç Yakıt Hesaplayıcı ile hesaplandı
''';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Paylaşım özelliği: $shareText'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
