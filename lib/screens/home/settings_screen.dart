import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:plante/app_settings.dart';
import 'package:plante/constants.dart';

class SettingsScreen extends StatelessWidget { // ← Plus besoin de StatefulWidget !
  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettings>(); // 👀 Écoute les changements

    return Scaffold(
      appBar: AppBar(
        title: Text(settings.t('settings')), // ✅ Traduit automatiquement
        backgroundColor: kPrimaryColor,
      ),
      body: ListView(
        padding: EdgeInsets.all(kDefaultPadding),
        children: [
          _buildCard(
            title: settings.t('appearance'),
            child: SwitchListTile(
              secondary: Icon(
                settings.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                color: kPrimaryColor,
              ),
              title: Text(settings.t('dark_mode')),
              value: settings.isDarkMode,
              activeColor: kPrimaryColor,
              onChanged: (value) => settings.toggleDarkMode(value), // ✅ Global
            ),
          ),

          _buildCard(
            title: settings.t('language'),
            child: ListTile(
              leading: Icon(Icons.translate, color: kPrimaryColor),
              title: Text(settings.t('app_language')),
              trailing: DropdownButton<String>(
                value: settings.selectedLanguage,
                underline: SizedBox(),
                onChanged: (value) => settings.changeLanguage(value!), // ✅ Global
                items: <String>['Français', 'English', 'Español']
                    .map((lang) => DropdownMenuItem(value: lang, child: Text(lang)))
                    .toList(),
              ),
            ),
          ),

          _buildCard(
            title: settings.t('accessibility'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: Icon(Icons.format_size, color: kPrimaryColor),
                  title: Text(settings.t('font_size')),
                  trailing: Text("${settings.fontSize.toInt()} px"),
                ),
                Slider(
                  value: settings.fontSize,
                  min: 12,
                  max: 24,
                  divisions: 6,
                  activeColor: kPrimaryColor,
                  onChanged: (value) => settings.changeFontSize(value), // ✅ Global
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    settings.t('preview'),
                    style: TextStyle(fontSize: settings.fontSize), // ✅ Taille globale
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({required String title, required Widget child}) {
    return Card(
      margin: EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[700])),
          ),
          child,
        ],
      ),
    );
  }
}

