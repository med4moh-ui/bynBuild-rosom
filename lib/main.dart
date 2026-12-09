import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'app_state.dart';
import 'home_page.dart';

void main() {
  runApp(const MukhattitApp());
}

class MukhattitApp extends StatelessWidget {
  const MukhattitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مُخطِّط',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          primary: const Color(0xFF1F2937),
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
      ),
      builder: (context, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const HomePage(),
    );
  }
}