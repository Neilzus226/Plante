import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

class AppSettings extends ChangeNotifier {
  bool isDarkMode = false;
  String selectedLanguage = 'Français';
  double fontSize = 16.0;

  final GoogleTranslator _translator = GoogleTranslator();

  // 🧠 Cache pour éviter de retraduire ce qui l'est déjà
  final Map<String, String> _cache = {};

  // Correspondance langue → code ISO
  static const Map<String, String> _langCodes = {
    'Français': 'fr',
    'English': 'en',
    'Español': 'es',
  };

  // Traductions fixes de l'interface (pas besoin d'API pour ça)
  static const Map<String, Map<String, String>> _uiTranslations = {
    'Français': {
      'settings': 'Paramètres',
      'appearance': 'Apparence',
      'dark_mode': 'Mode Sombre',
      'language': 'Langue & Traduction',
      'app_language': "Langue de l'application",
      'accessibility': 'Accessibilité',
      'font_size': 'Taille de la police',
      'home': 'Accueil',
    },
    'English': {
      'settings': 'Settings',
      'appearance': 'Appearance',
      'dark_mode': 'Dark Mode',
      'language': 'Language & Translation',
      'app_language': 'App Language',
      'accessibility': 'Accessibility',
      'font_size': 'Font Size',
      'home': 'Home',
    },
    'Español': {
      'settings': 'Configuración',
      'appearance': 'Apariencia',
      'dark_mode': 'Modo Oscuro',
      'language': 'Idioma & Traducción',
      'app_language': 'Idioma de la app',
      'accessibility': 'Accesibilidad',
      'font_size': 'Tamaño de fuente',
      'home': 'Inicio',
    },
  };

  // Traduction UI (synchrone, depuis le dictionnaire)
  String t(String key) {
    return _uiTranslations[selectedLanguage]?[key] ?? key;
  }

  // ✅ Traduction automatique du CONTENU (asynchrone, avec cache)
  Future<String> translateContent(String text) async {
    // Si français → pas besoin de traduire
    if (selectedLanguage == 'Français') return text;

    // Clé unique = texte + langue cible
    final cacheKey = '$text|$selectedLanguage';

    // Si déjà traduit → retourner depuis le cache
    if (_cache.containsKey(cacheKey)) {
      return _cache[cacheKey]!;
    }

    try {
      final langCode = _langCodes[selectedLanguage] ?? 'fr';
      final translation = await _translator.translate(text, to: langCode);
      // Sauvegarder dans le cache
      _cache[cacheKey] = translation.text;
      return translation.text;
    } catch (e) {
      // En cas d'erreur réseau → retourner le texte original
      return text;
    }
  }

  void toggleDarkMode(bool value) {
    isDarkMode = value;
    notifyListeners();
  }

  void changeLanguage(String language) {
    selectedLanguage = language;
    notifyListeners();
  }

  void changeFontSize(double size) {
    fontSize = size;
    notifyListeners();
  }

  ThemeData get currentTheme => isDarkMode ? ThemeData.dark() : ThemeData.light();
}