import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/splash_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const GolestanGhadirApp());
}

class GolestanGhadirApp extends StatefulWidget {
  const GolestanGhadirApp({super.key});

  @override
  State<GolestanGhadirApp> createState() => _GolestanGhadirAppState();
}

class _GolestanGhadirAppState extends State<GolestanGhadirApp> {
  final AppState _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      state: _appState,
      child: MaterialApp(
        title: 'گلستان غدیر (غدیریون)',
        debugShowCheckedModeBanner: false,
        theme: GolestanTheme.light,
        locale: const Locale('fa', 'IR'),
        supportedLocales: const [Locale('fa', 'IR')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const SplashScreen(),
      ),
    );
  }
}
