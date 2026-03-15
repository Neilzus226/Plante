import 'package:flutter/material.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/details/details_screen.dart';
import 'package:plante/screens/home/translated_text.dart';

class RecomendsPlants extends StatelessWidget {
  const RecomendsPlants({
    Key? key,
    this.limit, this.searchQuery="",
  }) : super(key: key);

  final int? limit;
  final String searchQuery;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> plantData = [
      {
        "image": "assets/images/moringa.jpg",
        "title": "Moringa",
        "country": "Moringa oleifera",
        "vMedicinale":"Reconnu pour réguler la glycémie (diabète) et stimuler le système immunitaire. Il a des propriétés anti-inflammatoires et antiseptiques.",
        "vCosmetique":"L'huile de Moringa purifie la peau et stimule la pousse des cheveux. La poudre de feuilles s'utilise en masque revitalisant.",
        "vNutritionnelle":"C'est un super-aliment complet contenant des protéines, des acides aminés, du fer, du calcium et des vitamines (A, B, C, E).",
      },
      {
        "image": "assets/images/manguier.jpg",
        "title": "Manguier",
        "country": "Mangifera indica.",
        "vMedicinale":"Les feuilles en décoction sont utilisées contre le diabète, l'hypertension et les affections respiratoires (toux, asthme). L'écorce aide à traiter les maux de ventre.",
        "vCosmetique":"Le beurre de mangue (issu du noyau) est ultra-nourrissant pour la peau et les cheveux secs.",
        "vNutritionnelle":"Le fruit est une mine de vitamines A et C. Les jeunes feuilles sont parfois consommées en infusion pour leur richesse en antioxydants",
      },
      {
        "image": "assets/images/bananier.jpg",
        "title": "Bananier",
        "country": "Musa",
        "vMedicinale":"La sève est hémostatique (arrête les saignements). Les fleurs sont parfois utilisées pour réguler les cycles menstruels.",
        "vCosmetique":"La chair de banane écrasée est un excellent masque hydratant pour le visage et les cheveux.",
        "vNutritionnelle":"Très riche en potassium et en magnésium, idéal pour l'énergie musculaire et le système nerveux.",
      },
      {
        "image": "assets/images/papayer.jpg",
        "title": "Papayer",
        "country": "Carica papaya",
        "vMedicinale":"Les graines sont un vermifuge naturel. Le latex (sève) et les feuilles aident à la cicatrisation des plaies.",
        "vCosmetique":"La papaïne (enzyme du fruit) est utilisée dans les gommages naturels pour éliminer les peaux mortes.",
        "vNutritionnelle":"le fruit facilite la digestion des protéines. Il est riche en caroténoïdes.",
      },
      {
        "image": "assets/images/moringa.jpg",
        "title": "Moringa",
        "country": "Moringa oleifera",
        "vMedicinale":"Purifie l'air et asorbe l'humidité",
        "vCosmetique":"Purifie l'air et asorbe l'humidité",
        "vNutritionnelle":"Purifie l'air et asorbe l'humidité",
      },
      {
        "image": "assets/images/néré.jpg",
        "title": "Néré",
        "country": "Parkia Biglobosa",
        "vMedicinale":"Purifie l'air et asorbe l'humidité",
        "vCosmetique":"Purifie l'air et asorbe l'humidité",
        "vNutritionnelle":"Purifie l'air et asorbe l'humidité",
      },
      {
        "image": "assets/images/baobab.jpg",
        "title": "Baobab",
        "country": "Adansonia digitata",
        "vMedicinale":"La pulpe du fruit (pain de singe) est un anti-diarrhéique puissant. Les feuilles luttent contre l'inflammation.",
        "vCosmetique":"L'huile de baobab est précieuse pour l'élasticité de la peau, la cicatrisation et le soin des peaux matures.",
        "vNutritionnelle":"Purifie l'air et asorbe l'humidité",
      },
      {
        "image": "assets/images/tomate.jpg",
        "title": "Tomate",
        "country": "Malus domestica",
        "vMedicinale":"Régulateur de transit, aide à réduire le cholestérol.",
        "vCosmetique":"Vinaigre de cidre pour la brillance des cheveux.",
        "vNutritionnelle":"Riche en pectine et fibres douces.",
      },
      {
        "image": "assets/images/manioc.jpg",
        "title": "Manioc",
        "country": "Manihot esculenta",
        "vMedicinale":"Les feuilles traitent les brûlures et l'anémie.",
        "vCosmetique":"L'amidon calme les irritations cutanées.",
        "vNutritionnelle":"Source majeure de glucides (énergie).",
      },
      {
        "image": "assets/images/olie vera.jpg",
        "title": "Aloe vera",
        "country": "Aloe barbadensis",
        "vMedicinale":"Cicatrisant digestif (gel), traite les brûlures.",
        "vCosmetique":"Hydratant puissant, apaisant après-soleil.",
        "vNutritionnelle":"Contient des acides aminés (en jus).",
      },
      {
        "image": "assets/images/pomier.jpg",
        "title": "Pomier",
        "country": "Malus domestica",
        "vMedicinale":"Régulateur de transit, aide à réduire le cholestérol.",
        "vCosmetique":"Vinaigre de cidre pour la brillance des cheveux.",
        "vNutritionnelle":"Riche en pectine et fibres douces.",
      },
      {
        "image": "assets/images/tamarinier.jpg",
        "title": "Tamarinier",
        "country": "Tamarindus indica",
        "vMedicinale":"Laxatif léger, traite les maux de gorge et la fièvre.",
        "vCosmetique":"Éclaircissant naturel pour la peau (acides de fruits).",
        "vNutritionnelle":"Riche en Vitamine B et minéraux.",
      },
      {
        "image": "assets/images/menthe.jpg",
        "title": "Menthe",
        "country": "Mentha piperita",
        "vMedicinale":"Antispasmodique, aide à la digestion et aux maux de tête.",
        "vCosmetique":"Tonifiante et rafraîchissante (shampooing).",
        "vNutritionnelle":"Source de fer et de manganèse.",
      },
      {
        "image": "assets/images/figuier.jpg",
        "title": "figuier",
        "country": "Citrus limon",
        "vMedicinale":"Puissant antiseptique et antiviral. Il aide à la digestion et nettoie le foie.",
        "vCosmetique":"Éclaircit le teint, resserre les pores (astringent) et fait briller les cheveux.",
        "vNutritionnelle":"Source majeure de vitamine C et d'antioxydants qui boostent l'énergie.",
      },
      {
        "image": "assets/images/mais.jpg",
        "title": "Mais",
        "country": "Zea mays",
        "vMedicinale":"Les barbes de maïs sont diurétiques.",
        "vCosmetique":"Huile de maïs pour assouplir la peau.",
        "vNutritionnelle":"Riche en magnésium et Vitamine B.",
      },
      {
        "image": "assets/images/choux.jpg",
        "title": "Chou",
        "country": "Brassica oleracea",
        "vMedicinale":"Anti-inflammatoire (ulcères), dépuratif.",
        "vCosmetique":"Apaisant en cataplasme sur les irritations.",
        "vNutritionnelle":"Très riche en fibres et Vitamine K.",
      },
      {
        "image": "assets/images/eucalyptus.jpg",
        "title": "Eucalyptus",
        "country": "Eucalyptus globulus",
        "vMedicinale":"Décongestionnant nasal, traite les bronchites.",
        "vCosmetique":"Purifiant pour les peaux grasses.",
        "vNutritionnelle":"Non comestible (sauf miel d'eucalyptus).",
      },
      {
        "image": "assets/images/cocotier.jpg",
        "title": "Cocotier",
        "country": "Cocos nucifera",
        "vMedicinale":"L'eau de coco est réhydratante et diurétique.",
        "vCosmetique":"L'huile de coco nourrit la peau et démaquille.",
        "vNutritionnelle":"Riche en lipides et électrolytes.",
      },
      {
        "image": "assets/images/citronnier.jpg",
        "title": "Citronnier",
        "country": "Citrus limon",
        "vMedicinale":"Puissant antiseptique et antiviral. Il aide à la digestion et nettoie le foie.",
        "vCosmetique":"Éclaircit le teint, resserre les pores (astringent) et fait briller les cheveux.",
        "vNutritionnelle":"Source majeure de vitamine C et d'antioxydants qui boostent l'énergie.",
      },
      {
        "image": "assets/images/riz.jpg",
        "title": "riz",
        "country": "Oryza sativa",
        "vMedicinale":"L'eau de riz calme les diarrhées.",
        "vCosmetique":"Eau de riz : Tonique pour le visage et les cheveux.",
        "vNutritionnelle":"Riche en glucides complexes.",
      },
      {
        "image": "assets/images/sorgho.jpg",
        "title": "sorgho",
        "country": "Sorgho bicolor",
        "vMedicinale":"Les gaines rouges sont utilisées contre l'anémie.",
        "vCosmetique":"Antioxydants pour la peau.",
        "vNutritionnelle":"Sans gluten, riche en fer et phosphore.",
      },
      {
        "image": "assets/images/oignon.jpg",
        "title": "oignon",
        "country": "Allium cepa",
        "vMedicinale":"Antibiotique naturel, aide à la circulation.",
        "vCosmetique":"Jus d'oignon pour stimuler la repousse des cheveux.",
        "vNutritionnelle":"Source de chrome et d'antioxydants.",
      },
      {
        "image": "assets/images/karité.jpg",
        "title": "karité",
        "country": "Vitellaria paradoxa",
        "vMedicinale":"Anti-inflammatoire pour les articulations.",
        "vCosmetique":"Beurre de Karité : Hydratant et cicatrisant majeur.",
        "vNutritionnelle":"Amandes riches en graisses saines.",
      },
      {
        "image": "assets/images/raisinier.jpg",
        "title": "Raisinier",
        "country": "Vitis vinifera",
        "vMedicinale":"",
        "vCosmetique":"Anti-âge : L'huile de pépins de raisin et les extraits de peau sont utilisés pour lutter contre les rides et le vieillissement cutané.",
        "vNutritionnelle":"Excellente source de vitamine C et potassium. Fournit des sucres rapides (glucose/fructose) pour une énergie immédiate.",
      },
      {
        "image": "assets/images/poids de terre.jpg",
        "title": "POids de terre",
        "country": "Vigna subterranea.",
        "vMedicinale":"Les infusions de graines sont parfois utilisées après l'accouchement pour la récupération.",
        "vCosmetique":"Exfoliant : Sa farine peut être utilisée comme gommage naturel pour nettoyer les pores.",
        "vNutritionnelle":"Aliment complet : C'est l'un des aliments les plus équilibrés au monde (contient des protéines, des glucides et des lipides sains).",
      },
      {
        "image": "assets/images/bambou.jpg",
        "title": "bambou",
        "country": "Bambusa vulgaris",
        "vMedicinale":"Reminéralisant (silice), bon pour les articulations.",
        "vCosmetique":"Poudre de bambou pour matifier le teint.",
        "vNutritionnelle":"Les jeunes pousses sont riches en fibres.",
      },
    ];
    // ✅ Filtre par nom ou nom scientifique
    final filtered = searchQuery.isEmpty
        ? plantData
        : plantData.where((plant) {
      final query = searchQuery.toLowerCase().trim();
      return
          plant["title"]!.toLowerCase().startsWith(query) ||
          plant["country"]!.toLowerCase().startsWith(query);
    }).toList();

    // ✅ Message si aucun résultat
    if (filtered.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Text("🌵", style: TextStyle(fontSize: 48)),
            const SizedBox(height: 12),
            Text(
              "Aucune plante trouvée pour \"$searchQuery\"",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 15),
            ),
          ],
        ),
      );
    }

    final displayedPlants = limit != null && limit! < filtered.length
        ? filtered.take(limit!).toList()
        : filtered;


    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: (limit == null || limit! > displayedPlants.length)
          ? displayedPlants.length
          : limit,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: kDefaultPadding,
        mainAxisSpacing: kDefaultPadding,
      ),
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      itemBuilder: (context, index) => RecomendPlantCard(
        image: displayedPlants[index]["image"]!,
        title: displayedPlants[index]["title"]!,
        country: displayedPlants[index]["country"]!,
        press: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailsScreen(
                image: displayedPlants[index]["image"]!,
                vMedicinale: displayedPlants[index]["vMedicinale"]!,
                vCosmetique: displayedPlants[index]["vCosmetique"]!,
                vNutritionnelle: displayedPlants[index]["vNutritionnelle"]!,
              ),
            ),
          );
        },
      ),
    );
  }
}

class RecomendPlantCard extends StatelessWidget {
  const RecomendPlantCard({
    super.key,
    required this.image,
    required this.title,
    required this.country,
    required this.press,
  });

  final String image, title, country;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Column(
        children: <Widget>[
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
                cacheWidth: 400,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(kDefaultPadding / 2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 10),
                  blurRadius: 50,
                  color: kPrimaryColor.withOpacity(0.23),
                ),
              ],
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        // ✅ SEUL CHANGEMENT : WidgetSpan remplace TextSpan pour le titre
                        WidgetSpan(
                          child: TranslatedText(
                            title.toUpperCase(),
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ),
                        const TextSpan(text: "\n"),
                        // ✅ SEUL CHANGEMENT : WidgetSpan remplace TextSpan pour le pays
                        WidgetSpan(
                          child: TranslatedText(
                            country.toUpperCase(),
                            style: TextStyle(
                              color: kPrimaryColor.withOpacity(0.5),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}