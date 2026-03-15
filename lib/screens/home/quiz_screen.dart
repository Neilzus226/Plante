import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:plante/constants.dart';
import 'package:plante/screens/home/translated_text.dart';

// --- DONNÉES ---
class PlantQuizData {
  final String title;
  final String scientificName;
  final String emoji;

  const PlantQuizData({
    required this.title,
    required this.scientificName,
    required this.emoji,
  });
}

final List<PlantQuizData> allPlants = [
  PlantQuizData(title: "Moringa",        scientificName: "Moringa oleifera",       emoji: "🌿"),
  PlantQuizData(title: "Manguier",       scientificName: "Mangifera indica",       emoji: "🥭"),
  PlantQuizData(title: "Bananier",       scientificName: "Musa",                   emoji: "🍌"),
  PlantQuizData(title: "Papayer",        scientificName: "Carica papaya",          emoji: "🍈"),
  PlantQuizData(title: "Néré",           scientificName: "Parkia Biglobosa",       emoji: "🌲"),
  PlantQuizData(title: "Baobab",         scientificName: "Adansonia digitata",     emoji: "🌳"),
  PlantQuizData(title: "Tomate",         scientificName: "Solanum lycopersicum",   emoji: "🍅"),
  PlantQuizData(title: "Manioc",         scientificName: "Manihot esculenta",      emoji: "🥔"),
  PlantQuizData(title: "Aloe vera",      scientificName: "Aloe barbadensis",       emoji: "🌵"),
  PlantQuizData(title: "Pommier",        scientificName: "Malus domestica",        emoji: "🍎"),
  PlantQuizData(title: "Tamarinier",     scientificName: "Tamarindus indica",      emoji: "🌰"),
  PlantQuizData(title: "Menthe",         scientificName: "Mentha piperita",        emoji: "🌱"),
  PlantQuizData(title: "Figuier",        scientificName: "Ficus carica",           emoji: "🍃"),
  PlantQuizData(title: "Maïs",           scientificName: "Zea mays",              emoji: "🌽"),
  PlantQuizData(title: "Chou",           scientificName: "Brassica oleracea",      emoji: "🥬"),
  PlantQuizData(title: "Eucalyptus",     scientificName: "Eucalyptus globulus",    emoji: "🍃"),
  PlantQuizData(title: "Cocotier",       scientificName: "Cocos nucifera",         emoji: "🥥"),
  PlantQuizData(title: "Citronnier",     scientificName: "Citrus limon",           emoji: "🍋"),
  PlantQuizData(title: "Riz",            scientificName: "Oryza sativa",           emoji: "🍚"),
  PlantQuizData(title: "Sorgho",         scientificName: "Sorgho bicolor",         emoji: "🌾"),
  PlantQuizData(title: "Oignon",         scientificName: "Allium cepa",            emoji: "🧅"),
  PlantQuizData(title: "Karité",         scientificName: "Vitellaria paradoxa",    emoji: "🌰"),
  PlantQuizData(title: "Raisinier",      scientificName: "Vitis vinifera",         emoji: "🍇"),
  PlantQuizData(title: "Poids de terre", scientificName: "Vigna subterranea",      emoji: "🥜"),
  PlantQuizData(title: "Bambou",         scientificName: "Bambusa vulgaris",       emoji: "🎋"),
  PlantQuizData(title: "Poivron",      scientificName: "Capsicum annuum",        emoji: "🫑"),
  PlantQuizData(title: "Neem",         scientificName: "Azadirachta indica",     emoji: "🍀"),
  PlantQuizData(title: "Oranger",      scientificName: "Citrus sinensis",        emoji: "🍊"),
  PlantQuizData(title: "Aubergine",    scientificName: "Solanum melongena",      emoji: "🍆"),
  PlantQuizData(title: "Fraisier",     scientificName: "Fragaria vesca",         emoji: "🍓"),
  PlantQuizData(title: "Framboisier",  scientificName: "Rubus idaeus",           emoji: "🫐"),
  PlantQuizData(title: "Piment",       scientificName: "Capsicum frutescens",    emoji: "🌶️"),
  PlantQuizData(title: "Anacardier",   scientificName: "Anacardium occidentale", emoji: "🥜"),
];

// --- MODÈLE DE QUESTION ---
class QuizQuestion {
  final PlantQuizData plant;
  final List<String> options;
  QuizQuestion({required this.plant, required this.options});
}

// --- ÉCRAN PRINCIPAL ---
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<QuizQuestion> questions = [];
  int currentIndex = 0;
  int score = 0;
  String? selectedAnswer;
  bool showResult = false;
  bool finished = false;

  // ✅ Minuteur
  static const int _timerDuration = 15;
  int _timeLeft = _timerDuration;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _generateQuestions();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // ✅ Démarre le minuteur pour chaque question
  void _startTimer() {
    _timer?.cancel();
    setState(() => _timeLeft = _timerDuration);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft <= 1) {
        timer.cancel();
        // Temps écoulé → on passe à la question suivante automatiquement
        if (selectedAnswer == null) {
          setState(() {
            selectedAnswer = ""; // Aucune réponse
            showResult = true;
          });
        }
      } else {
        setState(() => _timeLeft--);
      }
    });
  }

  void _generateQuestions() {
    final rng = Random();
    final shuffled = [...allPlants]..shuffle(rng);

    questions =shuffled.map((plant) {
      final wrong = allPlants
          .where((p) => p.scientificName != plant.scientificName)
          .toList()
        ..shuffle(rng);
      final List<String> options = [
        plant.scientificName,
        ...wrong.take(3).map((p) => p.scientificName)
      ]..shuffle(rng);
      return QuizQuestion(plant: plant, options: options);
    }).toList();

    setState(() {
      currentIndex = 0;
      score = 0;
      selectedAnswer = null;
      showResult = false;
      finished = false;
    });

    _startTimer(); // ✅ Lance le minuteur dès le début
  }

  void _handleAnswer(String answer) {
    if (selectedAnswer != null) return;
    _timer?.cancel(); // ✅ Arrête le minuteur dès qu'on répond
    setState(() {
      selectedAnswer = answer;
      showResult = true;
      if (answer == questions[currentIndex].plant.scientificName) score++;
    });
  }

  void _handleNext() {
    if (currentIndex + 1 >= questions.length) {
      _timer?.cancel();
      setState(() => finished = true);
    } else {
      setState(() {
        currentIndex++;
        selectedAnswer = null;
        showResult = false;
      });
      _startTimer(); // ✅ Relance le minuteur pour la prochaine question
    }
  }

  // ✅ Arrêt du quiz et affichage des résultats immédiatement
  void _stopQuiz() {
    _timer?.cancel();
    showDialog(
      context: context,
      builder: (_) =>
          AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
            title: const TranslatedText("⚠️ Arrêter le quiz ?",
                style: TextStyle(fontWeight: FontWeight.bold)),
            content: TranslatedText(
              "Vous avez répondu à $currentIndex question(s) sur ${questions
                  .length}.\n"
                  "Score actuel : $score / $currentIndex",
            ),
            actions: [
              // Continuer
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _startTimer(); // Relance le minuteur
                },
                child: TranslatedText(
                    "Continuer", style: TextStyle(color: kPrimaryColor)),
              ),
              // Voir résultats
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  setState(() => finished = true);
                },
                child: const TranslatedText("Voir résultats",
                    style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf1f8f3),
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.quiz_outlined, color: Colors.white),
            const SizedBox(width: 8),
            const Expanded(
              child: TranslatedText(
                "Quiz Botanique",
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

            ),
          ],
        ),
        actions: [
          // ✅ Score
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TranslatedText(
                "⭐ $score",
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          // ✅ Bouton STOP
          if (!finished)
            IconButton(
              tooltip: "Arrêter le quiz",
              icon: const Icon(Icons.stop_circle_outlined, color: Colors.white),
              onPressed: _stopQuiz,
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: finished ? _buildFinished() : _buildQuestion(),
    );
  }

  // --- VUE QUESTION ---
  Widget _buildQuestion() {
    if (questions.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    final q = questions[currentIndex];
    final progress = (currentIndex + 1) / questions.length;

    Color timerColor = kPrimaryColor;
    if (_timeLeft <= 5)
      timerColor = Colors.red;
    else if (_timeLeft <= 10) timerColor = Colors.orange;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.green.shade100,
              valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TranslatedText("${currentIndex + 1} / ${questions.length}",
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
              // "pts" est une unité, mais on peut traduire si besoin
              TranslatedText("$score pts",
                  style: TextStyle(
                      color: kPrimaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),

          // Minuteur circulaire
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 64,
                height: 64,
                child: CircularProgressIndicator(
                  value: _timeLeft / _timerDuration,
                  strokeWidth: 6,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation<Color>(timerColor),
                ),
              ),
              Text("$_timeLeft",
                style: TextStyle(fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: timerColor),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 8),
                  blurRadius: 24,
                  color: kPrimaryColor.withOpacity(0.1),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(q.plant.emoji, style: const TextStyle(fontSize: 60)),
                const SizedBox(height: 8),
                const TranslatedText(
                  "Quel est le nom scientifique de...",
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 4),
                // Le nom de la plante ne se traduit pas (Nom propre)
                TranslatedText(
                  q.plant.title,
                  style: TextStyle(fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryColor
                  ),
                ),
                const SizedBox(height: 24),

                // Options
                ...q.options
                    .asMap()
                    .entries
                    .map((entry) {
                  final i = entry.key;
                  final option = entry.value;
                  final isCorrect = option == q.plant.scientificName;
                  final isSelected = option == selectedAnswer;
                  final letters = ["A", "B", "C", "D"];

                  Color bgColor = const Color(0xFFf8faf8);
                  Color borderColor = const Color(0xFFe0ece4);
                  Color textColor = const Color(0xFF2d4a3e);

                  if (showResult) {
                    if (isCorrect) {
                      bgColor = const Color(0xFFd8f3dc);
                      borderColor = kPrimaryColor;
                      textColor = const Color(0xFF1b4332);
                    } else if (isSelected && !isCorrect) {
                      bgColor = const Color(0xFFffe8e8);
                      borderColor = Colors.redAccent;
                      textColor = Colors.red.shade900;
                    }
                  }

                  return GestureDetector(
                    onTap: () => _handleAnswer(option),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: borderColor, width: 2),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                                color: Color(0xFFe0ece4),
                                shape: BoxShape.circle),
                            child: Center(
                              child: Text(letters[i],
                                  style: TextStyle(fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: textColor)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(option,
                              // Noms scientifiques (Latin) : pas de traduction
                              style: TextStyle(color: textColor,
                                  fontSize: 14,
                                  fontStyle: FontStyle.italic),
                            ),
                          ),
                          if (showResult && isCorrect) const Icon(
                              Icons.check_circle, color: Colors.green),
                          if (showResult && isSelected &&
                              !isCorrect) const Icon(
                              Icons.cancel, color: Colors.red),
                        ],
                      ),
                    ),
                  );
                }),

                // ✅ Feedback temps écoulé traduit
                if (showResult && selectedAnswer == "") ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TranslatedText(
                      "⏱️ Temps écoulé ! C'était : ${q.plant.scientificName}",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold,
                          color: Colors.orange.shade900),
                    ),
                  ),
                ],

                // Feedback réponse traduit
                if (showResult && selectedAnswer != "") ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: selectedAnswer == q.plant.scientificName
                          ? const Color(0xFFd8f3dc)
                          : const Color(0xFFffe8e8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TranslatedText(
                      selectedAnswer == q.plant.scientificName
                          ? "✅ Bravo ! ${q.plant.title} = ${q.plant
                          .scientificName}"
                          : "❌ C'était : ${q.plant.scientificName}",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: selectedAnswer == q.plant.scientificName
                            ? const Color(0xFF1b4332)
                            : Colors.red.shade900,
                      ),
                    ),
                  ),
                ],

                if (showResult) ...[
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: _handleNext,
                      child: TranslatedText(
                        currentIndex + 1 >= questions.length
                            ? "Voir les résultats 🏆"
                            : "Question suivante →",
                        style: const TextStyle(color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- VUE RÉSULTATS ---
  Widget _buildFinished() {
    final answered = currentIndex + (showResult ? 1 : 0);
    final pct = answered == 0 ? 0 : (score / answered * 100).round();
    final emoji = pct >= 80 ? "🏆" : pct >= 50 ? "🌿" : "📚";

    // On définit les clés de traduction pour les messages de fin
    String msg = "Continue à apprendre !";
    if (pct >= 80)
      msg = "Excellent botaniste !";
    else if (pct >= 50) msg = "Bon travail !";

    final color = pct >= 80 ? kPrimaryColor : pct >= 50 ? Colors.orange : Colors
        .redAccent;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 8),
                blurRadius: 24,
                color: kPrimaryColor.withOpacity(0.1),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 64)),
              const SizedBox(height: 12),
              TranslatedText("Quiz terminé !",
                  style: TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold, color: color)),
              const SizedBox(height: 8),
              TranslatedText(msg,
                  style: const TextStyle(color: Colors.grey, fontSize: 16)),
              const SizedBox(height: 8),

              if (answered < questions.length)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(10)),
                  child: TranslatedText(
                    "Quiz arrêté à la question $answered / ${questions.length}",
                    style: TextStyle(
                        color: Colors.orange.shade800, fontSize: 13),
                  ),
                ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 32, vertical: 16),
                decoration: BoxDecoration(
                    color: color, borderRadius: BorderRadius.circular(20)),
                child: Text("$score / $answered",
                    style: const TextStyle(color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: answered == 0 ? 0 : score / answered,
                  minHeight: 8,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
              const SizedBox(height: 8),
              TranslatedText("$pct% de bonnes réponses",
                  style: const TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _generateQuestions,
                  child: const TranslatedText("🔄 Rejouer",
                      style: TextStyle(color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}