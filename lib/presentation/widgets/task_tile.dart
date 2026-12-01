import 'package:flutter/material.dart';

import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/task.dart';
import '../format.dart';
import '../labels.dart';
import '../strings.dart';

/// One task row. [overdue] is computed by a provider, never in the widget.
class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.task,
    required this.dueLocal,
    required this.overdue,
    this.course,
    this.onTap,
    this.trailing,
  });

  final Task task;
  final DateTime dueLocal;
  final bool overdue;
  final Course? course;
  final VoidCallback? onTap;

  /// When given, replaces the default status chips.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final subtitleParts = <String>[
      if (course != null) course!.code,
      Fmt.dateTime(dueLocal),
      Labels.taskType(task.type),
    ];

    return Semantics(
      button: onTap != null,
      label:
          '${task.title}, ${subtitleParts.join(', ')}'
          '${overdue ? ', ${S.overdueLabel}' : ''}',
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: overdue
              ? BorderSide(
                  color: scheme.error.withValues(alpha: 0.4),
                  width: 1.5,
                )
              : BorderSide.none,
        ),
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 8,
          ),
          leading: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: overdue ? scheme.errorContainer : scheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Labels.taskTypeIcon(task.type),
              size: 22,
              color: overdue
                  ? scheme.onErrorContainer
                  : scheme.onPrimaryContainer,
            ),
          ),
          title: Text(
            task.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(
              color: overdue ? scheme.error : null,
              fontWeight: overdue ? FontWeight.w600 : FontWeight.w500,
              decoration: task.status == TaskStatus.completed
                  ? TextDecoration.lineThrough
                  : null,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              subtitleParts.join(' - '),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
          trailing: trailing ?? _buildTrailing(context),
        ),
      ),
    );
  }

  Widget _buildTrailing(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (overdue) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          S.overdueLabel,
          style: TextStyle(
            color: scheme.onErrorContainer,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    if (task.priority == Priority.high) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: scheme.tertiaryContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          S.priorityHigh,
          style: TextStyle(
            color: scheme.onTertiaryContainer,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    if (task.status == TaskStatus.inProgress) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: scheme.secondaryContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          S.statusInProgress,
          style: TextStyle(
            color: scheme.onSecondaryContainer,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
