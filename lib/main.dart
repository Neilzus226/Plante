import 'package:flutter/material.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/home/home_screen.dart';
import 'package:provider/provider.dart';        // ✅ Ajouté
import 'package:plante/app_settings.dart';       // ✅ Ajouté

void main() {
  runApp(
    // ✅ On enveloppe toute l'app avec ChangeNotifierProvider
    ChangeNotifierProvider(
      create: (_) => AppSettings(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ On écoute les changements de paramètres (thème, langue, police)
    final settings = context.watch<AppSettings>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catalogue de plantes',
      // ✅ Le thème change globalement quand l'utilisateur bascule mode sombre
      theme: settings.isDarkMode
          ? ThemeData.dark().copyWith(
        primaryColor: kPrimaryColor,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      )
          : ThemeData(
        scaffoldBackgroundColor: kBackgroundColor,
        primaryColor: kPrimaryColor,
        textTheme: Theme.of(context).textTheme.apply(bodyColor: kTextColor),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomeScreen(),
    );
  }
}