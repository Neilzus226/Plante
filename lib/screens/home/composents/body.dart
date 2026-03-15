import 'package:flutter/material.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/home/composents/featured_plants.dart';
import 'package:plante/screens/home/composents/header_with_seachbox.dart';
import 'package:plante/screens/home/composents/recomend_plants.dart';
import 'package:plante/screens/home/quiz_screen.dart';
import 'title_with_more_bbtn.dart';
import 'package:plante/screens/home/translated_text.dart';

class Body extends StatefulWidget {
  final String displayType;
  const Body({Key? key, required this.displayType}) : super(key: key);

  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  bool showAllRecommends = false;
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    // ✅ Mode recherche actif ou non
    final bool isSearching = searchQuery.isNotEmpty;

    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          HeaderWithSearchBox(size: size,
            onSearch: (query) => setState(() => searchQuery = query),
          ),

          // --- SECTION CATALOGUE ---
          if (widget.displayType == "all" || widget.displayType == "catalogue" || isSearching) ...[
            TitleWithMoreBtn(
              title: "Catalogue",
              press: () => setState(() => showAllRecommends = !showAllRecommends),
            ),
            RecomendsPlants(
                limit: showAllRecommends ? null : 6,
                searchQuery: searchQuery,
            ),
          ],

          // --- SECTION FAVORIS ---
          if (widget.displayType == "all" || widget.displayType == "favoris" || isSearching) ...[
            TitleWithMoreBtn(
              title: "Favoris",
              press: () => setState(() => showAllRecommends = !showAllRecommends),
            ),
            FeaturedPlantants(
              limit: showAllRecommends ? null : 6,
              searchQuery: searchQuery,
            ),
          ],

          if (!isSearching &&
              (widget.displayType == "all" ||
                  widget.displayType == "favoris")) ...[
            Padding(
              padding: const EdgeInsets.all(kDefaultPadding),
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const QuizScreen()),
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [kPrimaryColor, kPrimaryColor.withOpacity(0.7)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(0, 8),
                        blurRadius: 20,
                        color: kPrimaryColor.withOpacity(0.3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Icône Quiz
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.quiz_outlined,
                          color: Colors.red,
                          size: 35,
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Texte descriptif
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            TranslatedText(
                              "Quiz Botanique",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            TranslatedText(
                              "Testez vos connaissances sur les noms scientifiques !",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios,
                          color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ),
            ),
          ],

          const SizedBox(height: kDefaultPadding),
        ],
      ),
    );
  }
}