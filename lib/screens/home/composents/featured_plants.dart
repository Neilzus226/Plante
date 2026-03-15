import 'package:flutter/material.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/details/details_screen.dart';

class FeaturedPlantants extends StatelessWidget {
  const FeaturedPlantants({
    Key? key,
    this.limit, this.searchQuery="",
  }) : super(key: key);

  final int? limit;
  final String searchQuery;


  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> featuredData = [
      {
        "image": "assets/images/poivron.jpg",
        "title": "Poivron",
        "country": "Capsicum annuum",
        "vMedicinale": "Riche en vitamine C, renforce le système immunitaire. La capsaïcine (même faible dose) aide à la circulation sanguine et réduit l'inflammation.",
        "vCosmetique": "Stimule la production de collagène grâce à sa haute teneur en vitamine C. Utilisé en masque pour illuminer le teint et réduire les rides.",
        "vNutritionnelle": "Excellente source de vitamines A, C et B6. Très faible en calories, riche en antioxydants comme le lycopène et la lutéine.",
      },
      {
        "image": "assets/images/neem.jpg",
        "title": "Neem",
        "country": "Azadirachta indica",
        "vMedicinale": "Puissant antibactérien, antifongique et antiparasitaire. Les feuilles traitent le paludisme, le diabète et les infections cutanées. L'écorce est utilisée contre les fièvres.",
        "vCosmetique": "L'huile de neem traite l'acné, l'eczéma et le psoriasis. Fortifie les cheveux, combat les pellicules et les poux. Considéré comme l'un des meilleurs soins naturels pour la peau.",
        "vNutritionnelle": "Les jeunes feuilles sont consommées en Asie du Sud. Riches en acides aminés, calcium et vitamine C. Goût très amer — consommées en petites quantités.",
      },
      {
        "image": "assets/images/oranger.jpg",
        "title": "Oranger",
        "country": "Citrus sinensis",
        "vMedicinale": "Les feuilles en infusion calment l'anxiété et favorisent le sommeil. L'écorce a des propriétés digestives et antispasmodiques. Riche en flavonoïdes protecteurs cardiovasculaires.",
        "vCosmetique": "L'huile essentielle de fleur d'oranger (néroli) est apaisante et régénérante. Le zeste est utilisé comme exfoliant naturel. Tonifie et unifie le teint.",
        "vNutritionnelle": "Source majeure de vitamine C et de folates. Riche en fibres (pectine) qui régulent le transit. Les flavonoïdes protègent contre les maladies cardiovasculaires.",
      },
      {
        "image": "assets/images/aubergine.jpg",
        "title": "Aubergine",
        "country": "Solanum melongena",
        "vMedicinale": "Réduit le cholestérol grâce à la nasunine. Régule la glycémie, utile contre le diabète de type 2. Propriétés anti-inflammatoires et protectrices du foie.",
        "vCosmetique": "L'eau de cuisson apaise les irritations cutanées. La pulpe hydrate et resserre les pores. Utilisée en masque pour réduire les cernes et les poches sous les yeux.",
        "vNutritionnelle": "Très faible en calories, riche en fibres et en eau. Contient de la nasunine (antioxydant puissant) et des vitamines B1, B6 et K.",
      },
      {
        "image": "assets/images/fraichier.jpg",
        "title": "Fraisier",
        "country": "Fragaria vesca",
        "vMedicinale": "Les feuilles en décoction traitent la diarrhée et les inflammations buccales. Diurétique naturel. Les fruits renforcent le système immunitaire et protègent le cœur.",
        "vCosmetique": "Les fraises éclaircissent les taches pigmentaires et blanchissent les dents naturellement. L'acide salicylique contenu exfolie et désincruste les pores.",
        "vNutritionnelle": "Excellente source de vitamine C, manganèse et folates. Riches en antioxydants (anthocyanes) qui protègent contre le cancer et le vieillissement cellulaire.",
      },
      {
        "image": "assets/images/framboise.jpg",
        "title": "Framboisier",
        "country": "Rubus idaeus",
        "vMedicinale": "Les feuilles tonifient l'utérus — utilisées traditionnellement pendant la grossesse. Astringentes, elles traitent les diarrhées et les maux de gorge. Anti-inflammatoire.",
        "vCosmetique": "L'huile de pépins de framboise est un écran solaire naturel (SPF 28-50). Régénérante et anti-âge, elle nourrit les peaux sèches et matures en profondeur.",
        "vNutritionnelle": "Très riche en fibres, vitamine C et manganèse. Les ellagitanins sont parmi les antioxydants les plus puissants connus. Faible index glycémique.",
      },
      {
        "image": "assets/images/piment.jpg",
        "title": "Piment",
        "country": "Capsicum frutescens",
        "vMedicinale": "La capsaïcine est analgésique puissante — utilisée contre les douleurs articulaires et neuropathiques. Accélère le métabolisme et favorise la perte de poids. Antibactérien naturel.",
        "vCosmetique": "Stimule la microcirculation du cuir chevelu, favorisant la pousse des cheveux. En faible concentration, donne de l'éclat au teint et stimule la production de collagène.",
        "vNutritionnelle": "Extrêmement riche en vitamine C (plus que le citron). Contient des capsaicinoides qui brûlent les graisses. Source de vitamines A, E et de minéraux.",
      },
      {
        "image": "assets/images/anacard.jpg",
        "title": "Anacardier",
        "country": "Anacardium occidentale",
        "vMedicinale": "Le baume de cajou traite les verrues, cors et mycoses. Les feuilles en décoction régulent la glycémie (diabète). L'écorce est utilisée contre les diarrhées et les maux de dents.",
        "vCosmetique": "L'huile de noix de cajou nourrit et protège la peau sèche. Utilisée contre les crevasses et les cicatrices. La gomme de l'arbre est apaisante pour les irritations cutanées.",
        "vNutritionnelle": "La noix de cajou est riche en magnésium, zinc, fer et acides gras insaturés. La pomme de cajou (fruit charnu) est très riche en vitamine C — 5 fois plus que l'orange.",
      },
    ];

    // ✅ Filtre par nom ou nom scientifique
    final filtered = searchQuery.isEmpty
        ? featuredData
        : featuredData.where((plant) {
      final query = searchQuery.toLowerCase().trim();
      return plant["title"]!.toLowerCase().startsWith(query) ||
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
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: kDefaultPadding,
        mainAxisSpacing: kDefaultPadding,
      ),
      itemBuilder: (context, index) => FeaturePlantCard(
        image: displayedPlants[index]["image"]!,
        title: displayedPlants[index]["title"]!,
        country: displayedPlants[index]["country"]!,
        press: () {
          // 2. Navigation avec passage des 3 vertus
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

class FeaturePlantCard extends StatelessWidget {
  const FeaturePlantCard({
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
                cacheWidth: 400, // Optimisation pour ton écran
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
                        TextSpan(
                          text: "$title\n".toUpperCase(),
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                        TextSpan(
                          text: country.toUpperCase(),
                          style: TextStyle(
                            color: kPrimaryColor.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}