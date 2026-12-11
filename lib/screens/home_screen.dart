
import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_details_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Exam> exams = [
    Exam(subject: 'Математика', dateTime: DateTime(2026, 12, 5, 10, 0), rooms: ['Лабораторија 1']),
    Exam(subject: 'Програмски јазици', dateTime: DateTime(2026, 12, 18, 12, 0), rooms: ['Амфитеатар 2']),
    Exam(subject: 'Бази на податоци', dateTime: DateTime(2026, 12, 20, 9, 0), rooms: ['Сала 3', 'Сала 4']),
    Exam(subject: 'Веб програмирање', dateTime: DateTime(2026, 12, 22, 11, 0), rooms: ['Лабораторија 2']),
    Exam(subject: 'Оперативни системи', dateTime: DateTime(2026, 12, 25, 10, 0), rooms: ['Амфитеатар 1']),
    Exam(subject: 'Софтверско инженерство', dateTime: DateTime(2026, 12, 28, 12, 0), rooms: ['Сала 5']),
    Exam(subject: 'Компјутерски мрежи', dateTime: DateTime(2027, 1, 5, 9, 0), rooms: ['Лабораторија 3']),
    Exam(subject: 'Мобилни информациски системи', dateTime: DateTime(2027, 1, 8, 11, 0), rooms: ['Амфитеатар 2']),
    Exam(subject: 'Вештачка интелигенција', dateTime: DateTime(2027, 1, 12, 10, 0), rooms: ['Сала 2']),
    Exam(subject: 'Тестирање на софтвер', dateTime: DateTime(2027, 1, 15, 12, 0), rooms: ['Лабораторија 1']),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      backgroundColor: const Color(0xFFF3EFE5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF697653),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Распоред за испити - 233212',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF87936C),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Мој распоред',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Подготви се навреме за твоите испити!',
                  style: TextStyle(
                    color: Color(0xFFF5F0E6),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];

                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExamDetailsScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Chip(
              avatar: const Icon(
                Icons.event_note,
                color: Colors.white,
              ),
              backgroundColor: const Color(0xFF697653),
              label: Text(
                'Вкупно испити: ${sortedExams.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
