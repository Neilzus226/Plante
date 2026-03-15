import 'package:flutter/material.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/details/composents/image_and_icons.dart';
import 'package:plante/screens/home/translated_text.dart'; // ✅ Import ajouté

class Body extends StatefulWidget {
  final String image;
  final String vMedicinale;
  final String vCosmetique;
  final String vNutritionnelle;

  const Body({
    super.key,
    required this.image,
    required this.vMedicinale,
    required this.vCosmetique,
    required this.vNutritionnelle,
  });

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  String activeTab = "Medicinal";

  // ✅ Labels des onglets traduits selon la langue
  static const Map<String, Map<String, String>> _tabLabels = {
    'Medicinal':   {'fr': 'Médicinal',   'en': 'Medicinal',   'es': 'Medicinal'},
    'Cosmetique':  {'fr': 'Cosmétique',  'en': 'Cosmetic',    'es': 'Cosmético'},
    'Nutrition':   {'fr': 'Nutrition',   'en': 'Nutrition',   'es': 'Nutrición'},
  };

  static const Map<String, Map<String, String>> _propLabels = {
    'Medicinal':   {'fr': 'Propriétés Médicinales',  'en': 'Medicinal Properties',  'es': 'Propiedades Medicinales'},
    'Cosmetique':  {'fr': 'Propriétés Cosmétiques',  'en': 'Cosmetic Properties',   'es': 'Propiedades Cosméticas'},
    'Nutrition':   {'fr': 'Propriétés Nutritionnelles', 'en': 'Nutritional Properties', 'es': 'Propiedades Nutricionales'},
  };

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    String currentText = widget.vMedicinale;
    if (activeTab == "Cosmetique") currentText = widget.vCosmetique;
    if (activeTab == "Nutrition")  currentText = widget.vNutritionnelle;

    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ImageAndIcons(size: size, image: widget.image),

          const SizedBox(height: kDefaultPadding),

          // --- SÉLECTEUR D'ONGLETS ---
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildTabBtn("Medicinal",  Icons.medical_services_outlined),
                buildTabBtn("Cosmetique", Icons.face_retouching_natural),
                buildTabBtn("Nutrition",  Icons.restaurant),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // --- CARTE D'AFFICHAGE DYNAMIQUE ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 10),
                    blurRadius: 40,
                    color: kPrimaryColor.withOpacity(0.1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ✅ Titre de l'onglet traduit automatiquement
                  TranslatedText(
                    _propLabels[activeTab]!['fr']!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryColor,
                    ),
                  ),
                  const Divider(height: 30),
                  // ✅ Contenu traduit automatiquement
                  TranslatedText(
                    currentText,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: kTextColor.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: kDefaultPadding * 2),
        ],
      ),
    );
  }

  Widget buildTabBtn(String tabKey, IconData icon) {
    bool isActive = activeTab == tabKey;

    return GestureDetector(
      onTap: () => setState(() => activeTab = tabKey),
      child: Container(
        margin: const EdgeInsets.only(left: kDefaultPadding),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? kPrimaryColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: kPrimaryColor.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: isActive ? Colors.white : kPrimaryColor),
            const SizedBox(width: 8),
            TranslatedText(
              _tabLabels[tabKey]!['fr']!,
              style: TextStyle(
                color: isActive ? Colors.white : kPrimaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}