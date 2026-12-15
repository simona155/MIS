import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import 'exam_info_row.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  final VoidCallback onTap;

  final DateTime? referenceDate;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
    this.referenceDate,
  });

  @override
  Widget build(BuildContext context) {
    final passed = exam.isPassed(referenceDate: referenceDate);

    final Color cardColor = passed
        ? const Color(0xFFF1F3F5)
        : const Color(0xFFEEF4FF);
    final Color borderColor = passed
        ? const Color(0xFFCED4DA)
        : const Color(0xFF93C5FD);
    final Color accentColor = passed
        ? const Color(0xFF64748B)
        : const Color(0xFF1D4ED8);
    final Color badgeBgColor = passed
        ? const Color(0xFFE2E8F0)
        : const Color(0xFFDBEAFE);
    final Color titleColor = passed
        ? const Color(0xFF475569)
        : const Color(0xFF0F172A);

    return Card(
      color: cardColor,
      elevation: passed ? 0.5 : 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: borderColor, width: 1.2),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBgColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      passed ? 'Поминат' : 'Иден',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: accentColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ExamInfoRow(
                      icon: Icons.calendar_today_rounded,
                      iconColor: accentColor,
                      text: exam.formattedDate,
                      textStyle: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(
                            color: titleColor,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ExamInfoRow(
                      icon: Icons.access_time_rounded,
                      iconColor: accentColor,
                      text: exam.formattedTime,
                      textStyle: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(
                            color: titleColor,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ExamInfoRow(
                icon: Icons.meeting_room_rounded,
                iconColor: accentColor,
                text: exam.formattedRooms,
                textStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: titleColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
