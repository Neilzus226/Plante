import 'package:flutter/material.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/home/translated_text.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0,
        title: const TranslatedText("À Propos", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4), // Épaisseur de la bordure
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,
                      backgroundImage: AssetImage("assets/images/logo_app.jpg"),
                    ),
                  ),

                  const SizedBox(height: 15),
                  const Text(
                    "Plante ",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const TranslatedText(
                    "Version 1.0.0",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- SECTION STORYTELLING ---
                  _buildSectionTitle("Notre Mission"),
                  _buildInfoCard(
                    "Cette application est née d'une volonté de permettre au gens d'aprrendre les noms botanique des plantes et leurs vertus . Elle permet à chacun de redécouvrir la richesse des à travers la technologie.",
                    Icons.auto_awesome,
                  ),

                  const SizedBox(height: 20),

                  // --- SECTION DÉVELOPPEUR ---
                  _buildSectionTitle("Le Développeur"),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 5,
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundColor: kPrimaryColor,
                          child: Text("NE", style: TextStyle(color: Colors.white, fontSize: 24)),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text("SIA K JULIEN", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                              TranslatedText(
                                "Passionné par le développement mobile et les solutions à impact social.",
                                style: TextStyle(color: Colors.grey, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- SECTION ROADMAP (MODERNE) ---
                  _buildSectionTitle("Prochainement (Roadmap)"),
                  _buildRoadmapItem("Identification par Intelligence Artificielle", true),
                  _buildRoadmapItem("Géolocalisation des herbiers", true),
                  _buildRoadmapItem("Espace communautaire", true),

                  const SizedBox(height: 30),

                  // --- BOUTONS DE CONTACT ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildSocialBtn(Icons.language, "Portfolio"),
                      _buildSocialBtn(Icons.code, "GitHub"),
                      _buildSocialBtn(Icons.mail, "Contact"),
                    ],
                  ),

                  const SizedBox(height: 40),
                  const Center(
                    child: TranslatedText(
                      "Fait avec ❤️ au Burkina Faso",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS D'AIDE ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 5),
      child: TranslatedText(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
      ),
    );
  }

  Widget _buildInfoCard(String content, IconData icon) {
    return Card(
      elevation: 0,
      color: Colors.green.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: kPrimaryColor),
            const SizedBox(width: 15),
            Expanded(child: TranslatedText(content, style: const TextStyle(fontSize: 14))),
          ],
        ),
      ),
    );
  }

  Widget _buildRoadmapItem(String task, bool isDone) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(isDone ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isDone ? kPrimaryColor : Colors.grey, size: 20),
          const SizedBox(width: 10),
          Expanded(
              child:TranslatedText(
                  task,
                  style: TextStyle(
                      color: isDone ? Colors.black : Colors.grey,
                    fontSize: 14,)
              ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialBtn(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(icon: Icon(icon, color: kPrimaryColor), onPressed: () {}),
        ),
        const SizedBox(height: 5),
        TranslatedText(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}