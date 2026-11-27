import 'package:flutter/material.dart';

import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/task.dart';
import '../format.dart';
import '../labels.dart';
import '../strings.dart';
import 'status_chip.dart';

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
    final subtitleParts = <String>[
      if (course != null) course!.code,
      Fmt.dateTime(dueLocal),
      Labels.taskType(task.type),
    ];

    return Semantics(
      button: onTap != null,
      label: '${task.title}, ${subtitleParts.join(', ')}'
          '${overdue ? ', ${S.overdueLabel}' : ''}',
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: overdue
                  ? theme.colorScheme.errorContainer
                  : theme.colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Labels.taskTypeIcon(task.type),
              size: 21,
              color: overdue
                  ? theme.colorScheme.onErrorContainer
                  : theme.colorScheme.onSecondaryContainer,
            ),
          ),
          title: Text(
          task.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: overdue
              ? theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.error,
                  fontWeight: FontWeight.w600,
                )
              : theme.textTheme.titleMedium,
        ),
        subtitle: Text(
          subtitleParts.join(' · '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing:
            trailing ??
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (overdue)
                  const StatusChip.overdue(dense: true)
                else if (task.priority == Priority.high)
                  const StatusChip.priority(
                    priority: Priority.high,
                    dense: true,
                  )
                else if (task.status == TaskStatus.inProgress)
                  StatusChip.taskStatus(
                    taskStatus: task.status,
                    dense: true,
                  )
                else
                  const SizedBox.shrink(),
                if (task.score != null && task.maxScore != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    '${task.score!.toStringAsFixed(0)}/${task.maxScore!.toStringAsFixed(0)}',
                    style: theme.textTheme.labelSmall,
                  ),
                ],
              ],
            ),
          ),
        ),
    );
  }
}
