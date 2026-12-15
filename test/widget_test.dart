import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:exam_schedule/data/exam_data.dart';
import 'package:exam_schedule/main.dart';
import 'package:exam_schedule/models/exam.dart';
import 'package:exam_schedule/screens/exam_detail_screen.dart';
import 'package:exam_schedule/screens/exam_list_screen.dart';

void main() {
  testWidgets('App displays AppBar title and total exams badge', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ExamScheduleApp(studentIndex: '223067'));

    expect(find.text('Распоред за испити - 223067'), findsOneWidget);
    expect(hardcodedExams.length, greaterThanOrEqualTo(10));
    expect(find.text('Вкупно испити'), findsOneWidget);
    expect(find.text('${hardcodedExams.length}'), findsOneWidget);
  });

  testWidgets(
    'Exams are sorted chronologically and passed vs future cards have distinct colors',
    (WidgetTester tester) async {
      final referenceDate = DateTime(2026, 12, 15, 12, 0);
      final exams = [
        Exam(
          subjectName: 'Иден предмет',
          dateTime: DateTime(2026, 12, 20, 15, 0),
          rooms: ['Лаб. 1'],
        ),
        Exam(
          subjectName: 'Поминат предмет',
          dateTime: DateTime(2026, 12, 10, 9, 0),
          rooms: ['Лаб. 2'],
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: ExamListScreen(
            studentIndex: '223067',
            exams: exams,
            referenceDate: referenceDate,
          ),
        ),
      );

      final passedY = tester.getTopLeft(find.text('Поминат предмет')).dy;
      final futureY = tester.getTopLeft(find.text('Иден предмет')).dy;
      expect(passedY, lessThan(futureY));

      final cards = tester.widgetList<Card>(find.byType(Card)).toList();
      expect(cards.length, 2);
      expect(cards[0].color, isNot(equals(cards[1].color)));
    },
  );

  testWidgets('Tapping an exam card opens detail screen with remaining time', (
    WidgetTester tester,
  ) async {
    final referenceDate = DateTime(2026, 12, 15, 10, 0);
    final exams = [
      Exam(
        subjectName: 'Мобилни информациски системи',
        dateTime: DateTime(2026, 12, 18, 15, 0),
        rooms: ['Лаб. 200АБ', 'Лаб. 200В'],
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: ExamListScreen(
          studentIndex: '221001',
          exams: exams,
          referenceDate: referenceDate,
        ),
      ),
    );

    await tester.tap(find.text('Мобилни информациски системи'));
    await tester.pumpAndSettle();

    expect(find.byType(ExamDetailScreen), findsOneWidget);
    expect(find.text('Мобилни информациски системи'), findsOneWidget);
    expect(find.text('18.12.2026'), findsOneWidget);
    expect(find.text('15:00'), findsOneWidget);
    expect(find.text('Лаб. 200АБ, Лаб. 200В'), findsOneWidget);
    expect(find.text('3 дена, 5 часа'), findsOneWidget);
  });
}
