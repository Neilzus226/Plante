import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:plante/constants.dart';

class IconCard extends StatelessWidget {
  const IconCard({
    Key? key,
    required this.icon,
    this.onTap,
    this.isActive = false,   // ✅ Ajouté
  }) : super(key: key);

  final String icon;
  final VoidCallback? onTap;
  final bool isActive;       // ✅ Ajouté

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.symmetric(vertical: size.height * 0.03),
        padding: EdgeInsets.all(kDefaultPadding / 2),
        height: 62,
        width: 62,
        decoration: BoxDecoration(
          // ✅ Change de couleur quand actif
          color: isActive ? kPrimaryColor : kBackgroundColor,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 10),
              blurRadius: 22,
              color: kPrimaryColor.withOpacity(0.22),
            ),
            BoxShadow(
              offset: const Offset(-15, -15),
              blurRadius: 20,
              color: Colors.white,
            ),
          ],
        ),
        // ✅ L'icône devient blanche quand active
        child: ColorFiltered(
          colorFilter: isActive
              ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
              : const ColorFilter.mode(Colors.transparent, BlendMode.dst),
          child: SvgPicture.asset(icon),
        ),
      ),
    );
  }
}