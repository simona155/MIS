import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../widgets/exam_info_row.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  final DateTime? referenceDate;

  const ExamDetailScreen({
    super.key,
    required this.exam,
    this.referenceDate,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final passed = exam.isPassed(referenceDate: referenceDate);
    final accentColor = passed
        ? const Color(0xFF64748B)
        : const Color(0xFF1D4ED8);
    final bannerColor = passed
        ? const Color(0xFFF1F3F5)
        : const Color(0xFFEEF4FF);
    final borderColor = passed
        ? const Color(0xFFCED4DA)
        : const Color(0xFF93C5FD);

    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испит')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: borderColor, width: 1.2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            exam.subjectName,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Chip(
                          label: Text(
                            passed ? 'Поминат' : 'Иден',
                            style: TextStyle(
                              color: accentColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          backgroundColor: bannerColor,
                          side: BorderSide(color: borderColor),
                        ),
                      ],
                    ),
                    const Divider(height: 28),
                    ExamInfoRow(
                      icon: Icons.calendar_today_rounded,
                      iconColor: accentColor,
                      label: 'Датум на испит',
                      text: exam.formattedDate,
                      textStyle: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ExamInfoRow(
                      icon: Icons.access_time_rounded,
                      iconColor: accentColor,
                      label: 'Време',
                      text: exam.formattedTime,
                      textStyle: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ExamInfoRow(
                      icon: Icons.meeting_room_rounded,
                      iconColor: accentColor,
                      label: 'Простории',
                      text: exam.formattedRooms,
                      textStyle: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (exam.rooms.length > 1) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final room in exam.rooms)
                            Chip(
                              avatar: Icon(
                                Icons.location_on_outlined,
                                size: 16,
                                color: accentColor,
                              ),
                              label: Text(room),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: bannerColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderColor, width: 1.2),
              ),
              child: ExamInfoRow(
                icon: passed
                    ? Icons.history_rounded
                    : Icons.hourglass_bottom_rounded,
                iconColor: accentColor,
                label: 'Преостанато време до испитот',
                text: exam.remainingTimeText(referenceDate: referenceDate),
                textStyle: theme.textTheme.titleLarge?.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
