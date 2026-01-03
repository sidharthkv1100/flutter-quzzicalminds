import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

/// Root App
class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const QuizPage(),
    );
  }
}

/// Quiz Controller (Stateful)
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _questionIndex = 0;
  int _score = 0;

  final List<Map<String, Object>> _questions = [
    {
      'question': 'What is Flutter?',
      'answers': [
        {'text': 'A Programming Language', 'score': 0},
        {'text': 'A UI Framework', 'score': 1},
        {'text': 'A Database', 'score': 0},
        {'text': 'An OS', 'score': 0},
      ],
    },
    {
      'question': 'Which language is used in Flutter?',
      'answers': [
        {'text': 'Java', 'score': 0},
        {'text': 'Python', 'score': 0},
        {'text': 'Dart', 'score': 1},
        {'text': 'C++', 'score': 0},
      ],
    },
    {
      'question': 'Who developed Flutter?',
      'answers': [
        {'text': 'Apple', 'score': 0},
        {'text': 'Microsoft', 'score': 0},
        {'text': 'Google', 'score': 1},
        {'text': 'Facebook', 'score': 0},
      ],
    },
  ];

  void _answerQuestion(int score) {
    setState(() {
      _score += score;
      _questionIndex++;
    });
  }

  void _resetQuiz() {
    setState(() {
      _questionIndex = 0;
      _score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _questionIndex < _questions.length
            ? Quiz(
                questionData: _questions[_questionIndex],
                onAnswer: _answerQuestion,
              )
            : Result(score: _score, onRestart: _resetQuiz),
      ),
    );
  }
}

/// Quiz View (Stateless)
class Quiz extends StatelessWidget {
  final Map<String, Object> questionData;
  final Function(int) onAnswer;

  const Quiz({
    super.key,
    required this.questionData,
    required this.onAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QuestionWidget(questionText: questionData['question'] as String),
        const SizedBox(height: 20),
        ...(questionData['answers'] as List<Map<String, Object>>).map(
          (answer) => AnswerButton(
            answerText: answer['text'] as String,
            onPressed: () => onAnswer(answer['score'] as int),
          ),
        ),
      ],
    );
  }
}

/// Question Widget (Stateless)
class QuestionWidget extends StatelessWidget {
  final String questionText;

  const QuestionWidget({super.key, required this.questionText});

  @override
  Widget build(BuildContext context) {
    return Text(
      questionText,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    );
  }
}

/// Answer Button (Stateless)
class AnswerButton extends StatelessWidget {
  final String answerText;
  final VoidCallback onPressed;

  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(14),
        ),
        onPressed: onPressed,
        child: Text(answerText),
      ),
    );
  }
}

/// Result Screen (Stateless)
class Result extends StatelessWidget {
  final int score;
  final VoidCallback onRestart;

  const Result({super.key, required this.score, required this.onRestart});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Your Score: $score',
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: onRestart,
          child: const Text('Restart Quiz'),
        ),
      ],
    );
  }
}
