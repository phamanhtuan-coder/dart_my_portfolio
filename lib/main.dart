import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool light = false;
  bool vietnamese = false;

  ThemeData makeTheme(bool isLight) {
    final brightness = isLight ? Brightness.light : Brightness.dark;
    final primary = isLight ? const Color(0xff824005) : const Color(0xffffc284);
    final surface = isLight ? const Color(0xfffff9f3) : const Color(0xff12101b);
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: surface,
      colorScheme:
          ColorScheme.fromSeed(seedColor: primary, brightness: brightness)
              .copyWith(primary: primary, surface: surface),
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Phạm Anh Tuấn | Full-Stack Developer',
        debugShowCheckedModeBanner: false,
        theme: makeTheme(light),
        home: HomePage(
          vietnamese: vietnamese,
          onToggleLanguage: () => setState(() => vietnamese = !vietnamese),
          onToggleTheme: () => setState(() => light = !light),
        ),
      );
}
