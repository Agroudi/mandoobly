import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'routing/app_router.dart';
import 'theme/forest_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const MandoblyApp());
}

class MandoblyApp extends StatefulWidget {
  const MandoblyApp({super.key});

  @override
  State<MandoblyApp> createState() => _MandoblyAppState();
}

class _MandoblyAppState extends State<MandoblyApp> {
  final _router = createRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Mandobly',
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      theme: ForestTheme.light,
      darkTheme: ForestTheme.dark,
      // Light-first per the design specification; the dark theme is
      // scaffolded and ready to switch on.
      themeMode: ThemeMode.light,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('en', 'GB'),
        Locale('ar'),
        Locale('fr'),
      ],
      builder: (context, child) {
        // Clamp text scaling so the dense card layouts stay legible while
        // still honouring the user's accessibility preference.
        final scale = MediaQuery.textScalerOf(context).clamp(
          minScaleFactor: 1.0,
          maxScaleFactor: 1.4,
        );
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: scale),
          child: child!,
        );
      },
    );
  }
}
