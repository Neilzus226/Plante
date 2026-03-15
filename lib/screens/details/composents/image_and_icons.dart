import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/details/composents/icon_card.dart';

class ImageAndIcons extends StatefulWidget {  // ✅ StatefulWidget pour l'effet actif
  const ImageAndIcons({
    super.key,
    required this.size,
    required this.image,
  });

  final Size size;
  final String image;

  @override
  State<ImageAndIcons> createState() => _ImageAndIconsState();
}

class _ImageAndIconsState extends State<ImageAndIcons> {
  // ✅ État pour savoir quelle icône est active
  String activeIcon = "";

  void _onIconTap(String iconName, String message) {
    setState(() => activeIcon = iconName);

    // ✅ Affiche une info bulle en bas de l'écran
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: kPrimaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: kDefaultPadding * 3),
      child: SizedBox(
        height: widget.size.height * 0.8,
        child: Row(
          children: <Widget>[
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: kDefaultPadding * 3),
                child: Column(
                  children: <Widget>[
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
                        icon: SvgPicture.asset("assets/icons/back_arrow.svg"),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    const Spacer(),

                    // ✅ Icône Soleil → Ensoleillement
                    IconCard(
                      icon: "assets/icons/sun.svg",
                      isActive: activeIcon == "sun",
                      onTap: () => _onIconTap("sun", "☀️ Plante à exposition ensoleillée"),
                    ),

                    // ✅ Icône 2 → Arrosage
                    IconCard(
                      icon: "assets/icons/icon_2.svg",
                      isActive: activeIcon == "icon_2",
                      onTap: () => _onIconTap("icon_2", "💧 Arrosage modéré"),
                    ),

                    // ✅ Icône 3 → Température
                    IconCard(
                      icon: "assets/icons/icon_3.svg",
                      isActive: activeIcon == "icon_3",
                      onTap: () => _onIconTap("icon_3", "🌡️ Température tropicale"),
                    ),

                    // ✅ Icône 4 → Croissance
                    IconCard(
                      icon: "assets/icons/icon_4.svg",
                      isActive: activeIcon == "icon_4",
                      onTap: () => _onIconTap("icon_4", "🌱 Croissance rapide"),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: widget.size.height * 0.8,
              width: widget.size.width * 0.75,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(63),
                  bottomLeft: Radius.circular(63),
                ),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 10),
                    blurRadius: 60,
                    color: kPrimaryColor.withOpacity(0.29),
                  ),
                ],
                image: DecorationImage(
                  alignment: Alignment.center,
                  fit: BoxFit.cover,
                  image: ResizeImage(
                    AssetImage(widget.image),
                    width: 800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}