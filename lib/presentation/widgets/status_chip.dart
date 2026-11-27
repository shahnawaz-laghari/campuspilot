import 'package:flutter/material.dart';

import '../../domain/models/enums.dart';
import '../labels.dart';
import '../strings.dart';
import '../theme.dart';

/// A status badge that always combines text, icon and colour.
class StatusChip extends StatelessWidget {
  const StatusChip.attendance({
    super.key,
    required this.label,
    this.dense = false,
  }) : _kind = _ChipKind.attendance,
       taskStatus = null,
       priority = null;

  const StatusChip.taskStatus({
    super.key,
    required this.taskStatus,
    this.dense = false,
  }) : _kind = _ChipKind.taskStatus,
       label = null,
       priority = null;

  const StatusChip.priority({
    super.key,
    required this.priority,
    this.dense = false,
  }) : _kind = _ChipKind.priority,
       label = null,
       taskStatus = null;

  const StatusChip.overdue({super.key, this.dense = false})
    : _kind = _ChipKind.overdue,
      label = null,
      taskStatus = null,
      priority = null;

  final _ChipKind _kind;
  final AttendanceLabel? label;
  final TaskStatus? taskStatus;
  final Priority? priority;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final (String text, IconData icon, Color bg, Color fg) = switch (_kind) {
      _ChipKind.attendance => (
        Labels.attendanceLabel(label!),
        StatusColors.icon(label!),
        StatusColors.background(context, label!),
        StatusColors.foreground(context, label!),
      ),
      _ChipKind.taskStatus => (
        Labels.taskStatus(taskStatus!),
        taskStatus == TaskStatus.completed
            ? Icons.check_circle_outline
            : Icons.radio_button_unchecked,
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
      ),
      _ChipKind.priority => (
        Labels.priority(priority!),
        priority == Priority.high
            ? Icons.keyboard_double_arrow_up
            : Icons.remove,
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
      ),
      _ChipKind.overdue => (
        S.overdueLabel,
        Icons.warning_amber_rounded,
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
    };

    final padding = dense
        ? const EdgeInsets.symmetric(horizontal: 6, vertical: 2)
        : const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
    final textStyle = (dense
        ? Theme.of(context).textTheme.labelSmall
        : Theme.of(context).textTheme.labelMedium);

    return Semantics(
      label: text,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: fg.withValues(alpha: 0.14)),
          boxShadow: [
            BoxShadow(
              color: scheme.shadow.withValues(alpha: 0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: dense ? 12 : 14, color: fg),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                text,
                style: textStyle?.copyWith(color: fg),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _ChipKind { attendance, taskStatus, priority, overdue }
