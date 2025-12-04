import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const FlashcardApp());

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'English Flashcards',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const FlashcardPage(),
    );
  }
}

class FlashcardPage extends StatefulWidget {
  const FlashcardPage({super.key});

  @override
  State<FlashcardPage> createState() => _FlashcardPageState();
}

class _FlashcardPageState extends State<FlashcardPage>
    with SingleTickerProviderStateMixin {
  bool showFront = true;
  int currentIndex = 0;

  final List<Map<String, String>> words = [
    {'en': 'DIY store', 'uz': 'O‘z qo‘lingiz bilan do‘kon (qurilish do‘koni)'},
    {'en': 'end up', 'uz': 'oxir-oqibat bo‘lmoq'},
    {'en': 'enjoy', 'uz': 'zavqlanmoq'},
    {'en': 'entrepreneur', 'uz': 'tadbirkor'},
    {'en': 'estate agent\'s', 'uz': 'ko‘chmas mulk agentligi'},
    {'en': 'expect', 'uz': 'kutmoq'},
    {'en': 'fail', 'uz': 'muvaffaqiyatsizlikka uchramoq'},
    {'en': 'fancy', 'uz': 'yoqtirmoq, havas qilmoq'},
    {'en': 'florist\'s', 'uz': 'gul do‘koni'},
    {'en': 'funding', 'uz': 'mablag‘, moliyalashtirish'},
    {'en': 'garden centre', 'uz': 'bog‘ markazi'},
    {'en': 'get a refund', 'uz': 'pulni qaytarib olmoq'},
    {'en': 'give a refund', 'uz': 'pulni qaytarib bermoq'},
    {'en': 'greengrocer\'s', 'uz': 'sabzavotchi do‘koni'},
    {'en': 'hairdresser’s', 'uz': 'sartaroshxona'},
    {'en': 'income', 'uz': 'daromad'},
    {'en': 'investor', 'uz': 'sarmoyador'},
    {'en': 'jeweller’s', 'uz': 'zargarlik do‘koni'},
    {'en': 'keep', 'uz': 'saqlamoq'},
    {'en': 'launderette', 'uz': 'kir yuvish joyi'},
    {'en': 'lend', 'uz': 'qarzga bermoq'},
    {'en': 'lose', 'uz': 'yo‘qotmoq'},
    {'en': 'mind', 'uz': 'e’tibor qilmoq'},
    {'en': 'newsagent’s', 'uz': 'gazeta-jurnal do‘koni'},
    {'en': 'offer', 'uz': 'taklif qilmoq'},
    {'en': 'optician’s', 'uz': 'ko‘zoynak do‘koni'},
    {'en': 'owe', 'uz': 'qarz bo‘lmoq'},
    {'en': 'pay (for sth)', 'uz': 'pul to‘lamoq'},
    {'en': 'post-office', 'uz': 'pochta bo‘limi'},
    {'en': 'prefer', 'uz': 'afzal ko‘rmoq'},
    {'en': 'pretend', 'uz': 'o‘zini qilmoq'},
    {'en': 'price tag', 'uz': 'narx yorlig‘i'},
    {'en': 'profits', 'uz': 'foyda'},
    {'en': 'promise', 'uz': 'va’da bermoq'},
    {'en': 'receipt', 'uz': 'chek, kvitansiya'},
    {'en': 'refund', 'uz': 'pulni qaytarish'},
    {'en': 'refuse', 'uz': 'rad etmoq'},
    {'en': 'run out (of sth)', 'uz': 'tugamoq'},
    {'en': 'salary', 'uz': 'ish haqi'},
    {'en': 'sale', 'uz': 'sotuv, chegirma'},
    {'en': 'save', 'uz': 'tejamoq'},
    {'en': 'save up (for sth)', 'uz': 'pul yig‘moq'},
    {'en': 'sell', 'uz': 'sotmoq'},
    {'en': 'admit', 'uz': 'tan olmoq'},
    {'en': 'afford', 'uz': 'qodir bo‘lmoq'},
    {'en': 'agree', 'uz': 'rozi bo‘lmoq'},
    {'en': 'avoid', 'uz': 'saqlanmoq'},
    {'en': 'baker’s', 'uz': 'nonvoyxona'},
    {'en': 'bank', 'uz': 'bank'},
    {'en': 'bargain', 'uz': 'arzon narxda sotib olish'},
    {'en': 'be short of', 'uz': 'kam bo‘lmoq'},
    {'en': 'borrow', 'uz': 'qarz olmoq'},
    {'en': 'butcher’s', 'uz': 'go‘sht do‘koni'},
    {'en': 'buy', 'uz': 'sotib olmoq'},
    {'en': 'CEO', 'uz': 'bosh direktor'},
    {'en': 'charge', 'uz': 'to‘lov qilmoq'},
    {'en': 'charity shop', 'uz': 'xayriya do‘koni'},
    {'en': 'chemist’s', 'uz': 'dorixona'},
    {'en': 'choose', 'uz': 'tanlamoq'},
    {'en': 'clothes shop', 'uz': 'kiyim-kechak do‘koni'},
    {'en': 'coffee shop', 'uz': 'qahvaxona'},
    {'en': 'contract', 'uz': 'shartnoma'},
    {'en': 'cosmetics store', 'uz': 'kosmetika do‘koni'},
    {'en': 'cost', 'uz': 'narx, xarajat'},
    {'en': 'coupon', 'uz': 'kupon'},
    {'en': 'decide', 'uz': 'qaror qilmoq'},
    {'en': 'deli (delicatessen)', 'uz': 'tayyor ovqatlar do‘koni'},
    {'en': 'discount', 'uz': 'chegirma'},
  ];

  late AnimationController _controller;
  late Animation<double> _flipAnimation;

  final TextEditingController enController = TextEditingController();
  final TextEditingController uzController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _flipAnimation =
        Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    enController.dispose();
    uzController.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (showFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() {
      showFront = !showFront;
    });
  }

  void _nextCard() {
    setState(() {
      currentIndex = Random().nextInt(words.length);
      showFront = true;
      _controller.reverse();
    });
  }

  void _addWord() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text(
            'Yangi soʻz qoʻshish',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: enController,
                decoration: const InputDecoration(
                  labelText: 'Inglizcha soʻz',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: uzController,
                decoration: const InputDecoration(
                  labelText: 'Oʻzbekcha tarjima',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Bekor qilish'),
            ),
            ElevatedButton(
              onPressed: () {
                if (enController.text.isNotEmpty && uzController.text.isNotEmpty) {
                  setState(() {
                    words.add({
                      'en': enController.text,
                      'uz': uzController.text,
                    });
                    enController.clear();
                    uzController.clear();
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Qoʻshish'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final word = words[currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: const Text('📘 English Flashcards'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: GestureDetector(
            onTap: _flipCard,
            child: AnimatedBuilder(
              animation: _flipAnimation,
              builder: (context, child) {
                final isFront = _flipAnimation.value < 0.5;
                final rotationValue = isFront
                    ? _flipAnimation.value
                    : _flipAnimation.value - 1;

                return Transform(
                  transform: Matrix4.rotationY(pi * rotationValue),
                  alignment: Alignment.center,
                  child: Card(
                    elevation: 12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    color: isFront
                        ? Colors.white
                        : Colors.orangeAccent.withOpacity(0.9),
                    child: Container(
                      width: 330,
                      height: 230,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        isFront ? word['en']! : word['uz']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 26,
                          color: isFront ? Colors.blueAccent : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton.extended(
            onPressed: _addWord,
            icon: const Icon(Icons.add),
            label: const Text('Add word'),
            backgroundColor: Colors.green,
          ),
          const SizedBox(width: 20),
          FloatingActionButton.extended(
            onPressed: _nextCard,
            icon: const Icon(Icons.refresh),
            label: const Text('Next'),
            backgroundColor: Colors.deepOrange,
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
