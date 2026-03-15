import 'package:flutter/material.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/home/home_screen.dart';
import 'package:plante/screens/home/settings_screen.dart';

class MyBottomNavBar extends StatefulWidget {
  final int currentIndex; // ✅ Reçoit l'index depuis le parent

  const MyBottomNavBar({super.key, this.currentIndex = 0});

  @override
  State<MyBottomNavBar> createState() => _MyBottomNavBarState();
}

class _MyBottomNavBarState extends State<MyBottomNavBar> {
  late int activeIndex;

  @override
  void initState() {
    super.initState();
    activeIndex = widget.currentIndex; // ✅ Initialise depuis le parent
  }

  void _onTap(int index) {
    setState(() => activeIndex = index);

    switch (index) {
      case 0:
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen(initialMenu: "all", navIndex: 0)),
              (route) => false,
        );
        break;
      case 1:
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen(initialMenu: "catalogue", navIndex: 1)),
              (route) => false,
        );
        break;
      case 2:
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen(initialMenu: "favoris", navIndex: 2)),
              (route) => false,
        );
        break;
      case 3:
        setState(() => activeIndex = 3);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => SettingsScreen()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: kDefaultPadding,
        right: kDefaultPadding,
        bottom: kDefaultPadding,
      ),
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, -10),
            blurRadius: 35,
            color: kPrimaryColor.withOpacity(0.38),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavBtn(icon: Icons.home_rounded,      index: 0, label: "Accueil"),
          _buildNavBtn(icon: Icons.grid_view_rounded, index: 1, label: "Catalogue"),
          _buildNavBtn(icon: Icons.favorite_rounded,  index: 2, label: "Favoris"),
          _buildNavBtn(icon: Icons.settings_rounded,  index: 3, label: "Paramètres"),
        ],
      ),
    );
  }

  Widget _buildNavBtn({required IconData icon, required int index, required String label}) {
    final bool isActive = activeIndex == index;

    return GestureDetector(
      onTap: () => _onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isActive ? kPrimaryColor.withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isActive ? kPrimaryColor : Colors.grey, size: 22),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                color: isActive ? kPrimaryColor : Colors.grey,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 3,
              width: isActive ? 16 : 0,
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}