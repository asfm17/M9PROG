import 'dart:io';

void main() {
  List<Map<String, dynamic>> questions = [
    {
      'question': 'What is the capital of France?',
      'options': ['Berlin', 'London', 'Paris', 'Madrid'],
      'answer': 3
    },
    {
      'question': 'Which planet is known as the Red Planet?',
      'options': ['Earth', 'Mars', 'Jupiter', 'Venus'],
      'answer': 2
    },
    {
      'question': 'Who wrote "Romeo and Juliet"?',
      'options': ['Charles Dickens', 'William Shakespeare', 'Mark Twain', 'Jane Austen'],
      'answer': 2
    },
    {
      'question': 'What is the largest ocean on Earth?',
      'options': ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
      'answer': 4
    },
    {
      'question': 'Which element has the chemical symbol O?',
      'options': ['Gold', 'Oxygen', 'Silver', 'Iron'],
      'answer': 2
    },
  ];

  int score = 0;

  print('Welcome to the Quiz!\n');

  for (int i = 0; i < questions.length; i++) {
    var q = questions[i];
    print('Question ${i + 1}: ${q['question']}');
    for (int j = 0; j < q['options'].length; j++) {
      print('${j + 1}. ${q['options'][j]}');
    }
    stdout.write('Your answer (1-4): ');
    String? input = stdin.readLineSync();
    int? answer = int.tryParse(input ?? '');
    if (answer == q['answer']) {
      print('Correct!\n');
      score++;
    } else {
      print('Wrong! The correct answer was ${q['answer']}. ${q['options'][q['answer'] - 1]}\n');
    }
  }

  print('Quiz finished! Your score: $score/${questions.length}');
}