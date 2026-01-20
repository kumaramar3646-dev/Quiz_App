
import 'package:flutter/material.dart';

class QuizQuestionPage extends StatefulWidget {
  final String syllabusName;

  const QuizQuestionPage({super.key, required this.syllabusName});

  @override
  State<QuizQuestionPage> createState() => _QuestionPageState();
}

class _QuestionPageState extends State<QuizQuestionPage> {

  late String syllabusName;

  int currentIndex = 0;
  int? selectedOption;
  bool isAnswered = false;

  int correct = 0;   // ✅ correct count
  int wrong = 0;     // ❌ wrong count

  final List<Map<String, dynamic>> questions = [
    {
      "question": "भारत की राजधानी क्या है?",
      "options": ["दिल्ली", "मुंबई", "कोलकाता", "चेन्नई"],
      "answer": 0
    },
    {
      "question": "भारत के राष्ट्रीय ध्वज (तिरंगे) में कितने रंग हैं?",
      "options": ["दो", "तीन", "चार", "पाँच"],
      "answer": 1
    },
    {
      "question": "भारत का राष्ट्रीय पशु कौन सा है?",
      "options": ["शेर", "हाथी", "बाघ", "चीता"],
      "answer": 2
    },
    {
      "question": "क्षेत्रफल की दृष्टि से भारत का सबसे बड़ा राज्य कौन सा है?",
      "options": ["उत्तर प्रदेश", "महाराष्ट्र", "राजस्थान", "मध्य प्रदेश"],
      "answer": 2
    },
    {
      "question": "भारत का राष्ट्रीय पक्षी कौन सा है?",
      "options": ["कौआ", "तोता", "कबूतर", "मोर"],
      "answer": 3
    },
    {
      "question": "भारत में पहली रेल कहाँ से कहाँ तक चली थी?",
      "options": [
        "दिल्ली से आगरा",
        "मुंबई से ठाणे",
        "कोलकाता से दिल्ली",
        "चेन्नई से मैसूर"
      ],
      "answer": 1
    },

  ];

  @override
  void initState() {
    super.initState();
    syllabusName = widget.syllabusName;
  }

  @override
  Widget build(BuildContext context) {

    // => RESULT PAGE
    if (currentIndex >= questions.length) {
      return Scaffold(
        appBar: AppBar(title: Text(syllabusName)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "🎉Quiz Complete 🎉",
                style: TextStyle(fontSize: 31, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 21),
              Text("Total Questions : ${questions.length}",style: TextStyle(fontSize: 18),),
              Text("Correct : $correct ✅",style: TextStyle(fontSize: 25),),
              Text("Wrong : $wrong ❌",style: TextStyle(fontSize: 25),),
            ],
          ),
        ),
      );
    }

    var q = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(title: Text(syllabusName)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Question ${currentIndex + 1} / ${questions.length}",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 12),

            Text(
              q["question"],
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // => OPTIONS
            ...List.generate(4, (index) {

              Color bgColor = Colors.blue;

              if (isAnswered) {
                if (index == q["answer"]) {
                  bgColor = Colors.green.shade300;
                } else if (index == selectedOption) {
                  bgColor = Colors.red.shade300;
                }
              }

              return GestureDetector(
                onTap: () {
                  if (isAnswered) return;

                  setState(() {
                    selectedOption = index;
                    isAnswered = true;

                    // => SCORE LOGIC
                    if (index == q["answer"]) {
                      correct++;
                    } else {
                      wrong++;
                    }
                  });
                },
                child: Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: Colors.black),
                  ),
                  child: Text(
                    q["options"][index],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              );
            }),

            const Spacer(),

            // => NEXT BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  elevation: 7,
                  backgroundColor: Colors.blueGrey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: !isAnswered
                    ? null
                    : () {
                  setState(() {
                    currentIndex++;
                    selectedOption = null;
                    isAnswered = false;
                  });
                },
                child: const Text("Next",style: TextStyle(fontSize: 21,),),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
