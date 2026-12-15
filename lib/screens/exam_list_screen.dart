import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/total_exams_badge.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  final String studentIndex;

  final List<Exam> exams;

  final DateTime? referenceDate;

  const ExamListScreen({
    super.key,
    required this.studentIndex,
    required this.exams,
    this.referenceDate,
  });

  @override
  Widget build(BuildContext context) {
    final sortedExams = List<Exam>.from(exams)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $studentIndex'),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];
                return ExamCard(
                  exam: exam,
                  referenceDate: referenceDate,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ExamDetailScreen(
                          exam: exam,
                          referenceDate: referenceDate,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          TotalExamsBadge(totalExams: sortedExams.length),
        ],
      ),
    );
  }
}
