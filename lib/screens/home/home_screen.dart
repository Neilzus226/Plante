import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plante/composents/my_bottom_nav_bar.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/home/composents/body.dart';
import 'package:plante/screens/home/translated_text.dart';
import 'package:plante/screens/home/settings_screen.dart';
import 'package:plante/screens/home/quiz_screen.dart';
import 'package:plante/screens/home/about_screen.dart';

class HomeScreen extends StatefulWidget {
  final String initialMenu;
  final int navIndex; // ✅ Ajouté

  const HomeScreen({
    super.key,
    this.initialMenu = "all",
    this.navIndex = 0, // ✅ Ajouté
  });

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String selectedMenu;

  @override
  void initState() {
    super.initState();
    selectedMenu = widget.initialMenu;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.5,
          height: MediaQuery.of(context).size.height * 0.8,
          child: Drawer(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(30)),
            ),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(color: kPrimaryColor),
                  padding: EdgeInsets.zero, // On enlève le padding par défaut pour coller la croix au bord
                  child: Stack(
                    children: [
                      // 1. Le texte centré
                      Center(
                        child: TranslatedText(
                          "Menu",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Positioned(
                        top: -12,
                        right: 5,
                        child: IconButton(
                          icon: const Icon(Icons.close, color: Colors.white, size: 30),
                          onPressed: () => Navigator.pop(context), // Ferme le Drawer
                        ),
                      ),
                    ],
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.home),
                  title: TranslatedText("Accueil"),
                  onTap: () {
                    setState(() => selectedMenu = "all");
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.grid_view),
                  title: TranslatedText("Catalogue"),
                  onTap: () {
                    setState(() => selectedMenu = "catalogue");
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.favorite),
                  title: TranslatedText("Favoris"),
                  onTap: () {
                    setState(() => selectedMenu = "favoris");
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.quiz_outlined),
                  title: TranslatedText("Quiz Botanique"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const QuizScreen()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: TranslatedText("À propos"),
                  onTap: () {
                    Navigator.pop(context); // Ferme le menu
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AboutScreen()), // Ouvre la nouvelle page
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: TranslatedText("Paramètres"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SettingsScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      appBar: buildAppBar(context),
      body: Body(displayType: selectedMenu),
      // ✅ On passe navIndex pour que la barre sache quel bouton est actif
      bottomNavigationBar: MyBottomNavBar(currentIndex: widget.navIndex),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: kPrimaryColor,
      elevation: 0,
      leading: Builder(
        builder: (context) => IconButton(
          icon: SvgPicture.asset("assets/icons/menu.svg"),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
    );
  }
}