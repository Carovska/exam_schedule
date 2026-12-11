
import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = exam.dateTime.isBefore(DateTime.now());

    return Card(
      color: isPast
          ? const Color(0xFFE5D9C8)
          : Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 7,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(13),
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE4E8D8),
          child: Icon(
            Icons.menu_book,
            color: isPast
                ? const Color(0xFF9B866D)
                : const Color(0xFF697653),
          ),
        ),
        title: Text(
          exam.subject,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: isPast
                ? const Color(0xFF8B7965)
                : const Color(0xFF45483B),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.calendar_month,
                    size: 18,
                    color: Color(0xFF78845E),
                  ),
                  const SizedBox(width: 7),
                  Text(
                    '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  const Icon(
                    Icons.access_time,
                    size: 18,
                    color: Color(0xFF78845E),
                  ),
                  const SizedBox(width: 7),
                  Text(
                    '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
                        '${exam.dateTime.minute.toString().padLeft(2, '0')}',
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 18,
                    color: Color(0xFF78845E),
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
              if (isPast)
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Text(
                    'Поминат испит',
                    style: TextStyle(
                      color: Color(0xFF8B7965),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: Color(0xFF9B927F),
        ),
      ),
    );
  }
}
