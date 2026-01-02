import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int questionIndex = 0;
  int score = 0;

  final List<Map<String, Object>> questions = [
    {
      'question': '1. Flutter কী?',
      'options': [
        {'text': 'একটি প্রোগ্রামিং ভাষা', 'score': 0},
        {'text': 'একটি UI framework', 'score': 1},
        {'text': 'একটি ডাটাবেজ', 'score': 0},
        {'text': 'একটি অপারেটিং সিস্টেম', 'score': 0},
      ]
    },
    {
      'question': '2. Flutter কে তৈরি করেছে?',
      'options': [
        {'text': 'Microsoft', 'score': 0},
        {'text': 'Apple', 'score': 0},
        {'text': 'Google', 'score': 1},
        {'text': 'Facebook', 'score': 0},
      ]
    },
    {
      'question': '3. Flutter কোন ভাষা ব্যবহার করে?',
      'options': [
        {'text': 'Java', 'score': 0},
        {'text': 'Kotlin', 'score': 0},
        {'text': 'Swift', 'score': 0},
        {'text': 'Dart', 'score': 1},
      ]
    },
    {
      'question': '4. Flutter দিয়ে কোন ধরনের অ্যাপ বানানো যায়?',
      'options': [
        {'text': 'শুধু Android', 'score': 0},
        {'text': 'শুধু iOS', 'score': 0},
        {'text': 'Web only', 'score': 0},
        {'text': 'Android, iOS, Web, Desktop', 'score': 1},
      ]
    },
    {
      'question': '5. Flutter-এর মূল বিল্ডিং ব্লক কী?',
      'options': [
        {'text': 'Class', 'score': 0},
        {'text': 'Function', 'score': 0},
        {'text': 'Widget', 'score': 1},
        {'text': 'Package', 'score': 0},
      ]
    },
    {
      'question': '6. StatelessWidget কী?',
      'options': [
        {'text': 'যেটার ডাটা পরিবর্ত ন হয়', 'score': 0},
        {'text': 'যেটার ডাটা পরিবর্ত ন হয় না', 'score': 1},
        {'text': 'ডাটাবেজ ব্যবহার করে', 'score': 0},
        {'text': 'API কল করে', 'score': 0},
      ]
    },
    {
      'question': '7. StatefulWidget কখন ব্যবহার করা হয়?',
      'options': [
        {'text': 'UI কখনো পরিবর্ত ন না হলে', 'score': 0},
        {'text': 'ডাটা পরিবর্ত ন হলে', 'score': 1},
        {'text': 'শুধু Text দেখাতে', 'score': 0},
        {'text': 'শুধু Image দেখাতে', 'score': 0},
      ]
    },
    {
      'question': '8. setState() এর কাজ কী?',
      'options': [
        {'text': 'অ্যাপ বন্ধ করা', 'score': 0},
        {'text': 'ডাটা সেভ করা', 'score': 0},
        {'text': 'UI রিফ্রেশ করা', 'score': 1},
        {'text': 'API কল করা', 'score': 0},
      ]
    },
    {
      'question': '9. Flutter এ main() ফাংশনের কাজ কী?',
      'options': [
        {'text': 'Widget বানানো', 'score': 0},
        {'text': 'অ্যাপ শুরু করা', 'score': 1},
        {'text': 'ডাটাবেজ তৈরি', 'score': 0},
        {'text': 'API সেট করা', 'score': 0},
      ]
    },
    {
      'question': '10. runApp() কী করে?',
      'options': [
        {'text': 'সার্ভার চালু করে', 'score': 0},
        {'text': 'Widget tree শুরু করে', 'score': 1},
        {'text': 'ডাটা লোড করে', 'score': 0},
        {'text': 'APK তৈরি করে', 'score': 0},
      ]
    },
  ];

  void answerQuestion(int answerScore) {
    setState(() {
      score += answerScore;
      questionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter MCQ Exam')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: questionIndex < questions.length
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              questions[questionIndex]['question'] as String,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...(questions[questionIndex]['options']
            as List<Map<String, Object>>)
                .map((option) {
              return ElevatedButton(
                onPressed: () =>
                    answerQuestion(option['score'] as int),
                child: Text(option['text'] as String),
              );
            }),
          ],
        )
            : Center(
          child: Text(
            'আপনার মোট স্কোর: $score / 10',
            style: const TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
