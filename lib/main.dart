import 'package:material_ui/material_ui.dart';

import 'data/exam_data.dart';
import 'screens/exam_list_screen.dart';

void main() {
  runApp(const ExamScheduleApp(studentIndex: '223067'));
}

class ExamScheduleApp extends StatelessWidget {
  final String studentIndex;

  const ExamScheduleApp({
    super.key,
    this.studentIndex = '223067',
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF1D4ED8));

    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        appBarTheme: AppBarTheme(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
        ),
      ),
      home: ExamListScreen(
        studentIndex: studentIndex,
        exams: hardcodedExams,
      ),
    );
  }
}
