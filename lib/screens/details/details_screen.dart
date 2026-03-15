import 'package:flutter/material.dart';
import 'package:plante/screens/details/composents/body.dart';

class DetailsScreen extends StatelessWidget{
  final String image;
  final String vMedicinale;
  final String vCosmetique;
  final String vNutritionnelle;
  const DetailsScreen({
    super.key,
    required this.image,
    required this.vMedicinale,
    required this.vCosmetique,
    required this.vNutritionnelle,
  });

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Body(
        image: image,
        vMedicinale:vMedicinale,
        vCosmetique:vCosmetique,
        vNutritionnelle:vNutritionnelle,
      ),
    );
  }
}