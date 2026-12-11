
import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final difference = exam.dateTime.difference(DateTime.now());

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    final isPast = difference.isNegative;

    return Scaffold(
      backgroundColor: const Color(0xFFF3EFE5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF697653),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Детали за испит',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF87936C),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.menu_book,
                    color: Colors.white,
                    size: 35,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    exam.subject,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    isPast ? 'Испитот е завршен' : 'Информации за испитот',
                    style: const TextStyle(
                      color: Color(0xFFF5F0E6),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Информации',
              style: TextStyle(
                color: Color(0xFF45483B),
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(
                      Icons.calendar_month,
                      color: Color(0xFF697653),
                    ),
                    title: const Text('Датум'),
                    subtitle: Text(
                      '${exam.dateTime.day}.'
                          '${exam.dateTime.month}.'
                          '${exam.dateTime.year}',
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(
                      Icons.access_time,
                      color: Color(0xFF697653),
                    ),
                    title: const Text('Време'),
                    subtitle: Text(
                      '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
                          '${exam.dateTime.minute.toString().padLeft(2, '0')}',
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(
                      Icons.location_on,
                      color: Color(0xFF697653),
                    ),
                    title: const Text('Простории'),
                    subtitle: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Card(
              color: const Color(0xFFE5D9C8),
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(15),
                leading: Icon(
                  isPast
                      ? Icons.event_busy
                      : Icons.hourglass_bottom,
                  color: const Color(0xFF697653),
                  size: 30,
                ),
                title: const Text(
                  'Преостанато време',
                  style: TextStyle(
                    color: Color(0xFF45483B),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: Text(
                    isPast
                        ? 'Испитот е поминат'
                        : '$days дена, $hours часа',
                    style: const TextStyle(
                      color: Color(0xFF697653),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
