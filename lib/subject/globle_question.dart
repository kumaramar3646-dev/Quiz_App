import 'package:flutter/material.dart';

class GlobleQuestion extends StatefulWidget {
  final String syllabusName;

  const GlobleQuestion({super.key, required this.syllabusName});

  @override
  State<GlobleQuestion> createState() => _QuestionPageState();
}

class _QuestionPageState extends State<GlobleQuestion> {

  late String syllabusName;

  int currentIndex = 0;
  int? selectedOption;
  bool isAnswered = false;

  int correct = 0;   // ✅ correct count
  int wrong = 0;     // ❌ wrong count

  final List<Map<String, dynamic>> questions = [

    {"question":"What is the capital of India?","options":["Delhi","Mumbai","Kolkata","Chennai"],"answer":"0"},
    {"question":"What is the largest river in the world?","options":["Nile","Amazon","Yangtze","Mississippi"],"answer":"1"},

  ];

  @override
  void initState() {
    super.initState();
    syllabusName = widget.syllabusName;
  }

  @override
  Widget build(BuildContext context) {

    // 🎯 RESULT PAGE
    if (currentIndex >= questions.length) {
      return Scaffold(
        appBar: AppBar(title: Text(syllabusName)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "🎉Quiz Complete 🎉",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Text("Total Questions : ${questions.length}"),
              Text("Correct : $correct ✅"),
              Text("Wrong : $wrong ❌"),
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
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // => OPTIONS
            ...List.generate(4, (index) {

              Color bgColor = Colors.white;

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
                  margin: const EdgeInsets.only(bottom: 11),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: Colors.black12),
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
              child: ElevatedButton(
                onPressed: !isAnswered
                    ? null
                    : () {
                  setState(() {
                    currentIndex++;
                    selectedOption = null;
                    isAnswered = false;
                  });
                },
                child: const Text("Next"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
