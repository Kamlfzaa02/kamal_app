import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../task_model.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;
  final ValueChanged<bool?>? onCheckboxChanged;

  const TaskCard({
    super.key,
    required this.task,
    this.onTap,
    this.onCheckboxChanged,
  });

  // ===== PRIORITY COLORS =====
  Color _priorityBg() {
    switch (task.priority) {
      case 'Tinggi':
        return Colors.red.shade50;
      case 'Sedang':
        return Colors.orange.shade50;
      default:
        return Colors.green.shade50;
    }
  }

  Color _priorityText() {
    switch (task.priority) {
      case 'Tinggi':
        return Colors.red.shade800;
      case 'Sedang':
        return Colors.orange.shade800;
      default:
        return Colors.green.shade800;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateLabel = task.dueDate != null && task.dueDate!.isNotEmpty
        ? DateFormat('dd MMM yyyy').format(DateTime.parse(task.dueDate!))
        : '-';

    final bool done = task.isCompleted;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Material(
        color: Colors.white,
        elevation: 6,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Row(
            children: [
              // ===== LEFT STRIP (BLUE -> GREEN) =====
              Container(
                width: 8,
                height: 110,
                decoration: BoxDecoration(
                  color: done ? Colors.green.shade500 : Colors.blue.shade700,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                ),
              ),

              // ===== CONTENT =====
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ===== TITLE + STATUS =====
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              task.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: done
                                    ? Colors.green.shade900
                                    : Colors.blue.shade900,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: done
                                  ? Colors.green.shade50
                                  : Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              done ? 'Selesai' : 'Aktif',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: done
                                    ? Colors.green.shade800
                                    : Colors.blue.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // ===== DESCRIPTION =====
                      Text(
                        task.description.isEmpty ? '-' : task.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade700,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ===== CHIPS =====
                      Row(
                        children: [
                          // DATE
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: done
                                  ? Colors.green.shade50
                                  : Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  size: 14,
                                  color: done
                                      ? Colors.green.shade700
                                      : Colors.blue.shade700,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  dateLabel,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: done
                                        ? Colors.green.shade900
                                        : Colors.blue.shade900,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          // PRIORITY
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: _priorityBg(),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              task.priority,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _priorityText(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // ===== CHECKBOX =====
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () => onCheckboxChanged?.call(!done),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: done ? Colors.green.shade600 : Colors.white,
                      border: Border.all(
                        color: done
                            ? Colors.green.shade400
                            : Colors.blue.shade300,
                      ),
                    ),
                    child: Center(
                      child: done
                          ? const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 20,
                            )
                          : Icon(
                              Icons.circle_outlined,
                              color: Colors.blue.shade700,
                              size: 20,
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
