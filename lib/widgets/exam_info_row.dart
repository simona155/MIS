import 'package:material_ui/material_ui.dart';

class ExamInfoRow extends StatelessWidget {
  final IconData icon;

  final Color iconColor;

  final String text;

  final String? label;

  final TextStyle? textStyle;

  const ExamInfoRow({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.text,
    this.label,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveStyle =
        textStyle ??
        theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        );

    return Row(
      crossAxisAlignment: label != null
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(width: 8),
        Expanded(
          child: label == null
              ? Text(text, style: effectiveStyle)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label!,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(text, style: effectiveStyle),
                  ],
                ),
        ),
      ],
    );
  }
}
