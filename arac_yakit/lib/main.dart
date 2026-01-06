import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/journey_planner_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AracYakitApp());
}

class AracYakitApp extends StatelessWidget {
  const AracYakitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Araç Yakıt Hesaplayıcı',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,

      // Turkish localization
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('tr', 'TR'),
      ],
      locale: const Locale('tr', 'TR'),

      home: const JourneyPlannerScreen(),
    );
  }
}
