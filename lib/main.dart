import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool light = true;
  bool vietnamese = false;

  ThemeData makeTheme(bool isLight) {
    final brightness = isLight ? Brightness.light : Brightness.dark;
    final primary = isLight ? const Color(0xff9d2d20) : const Color(0xfff3a393);
    final surface = isLight ? const Color(0xfff6f3eb) : const Color(0xff191917);
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: surface,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: brightness,
      ).copyWith(primary: primary, surface: surface),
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
