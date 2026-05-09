import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../utils/mock_data.dart';
import '../widgets/common_widgets.dart';
import 'task_detail_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen>
    with SingleTickerProviderStateMixin {
  int _filterIndex = 0; // 0=All, 1=Coming, 2=Overdue
  final List<String> _filters = ['All', 'Coming', 'Overdue'];

  List<Task> get _filteredTasks {
    final all = MockDataService.tasks;
    switch (_filterIndex) {
      case 1: // Coming = not yet overdue, not done
        return all
            .where((t) => !t.isOverdue && t.statusId != 4)
            .toList();
      case 2: // Overdue
        return all.where((t) => t.isOverdue).toList();
      default:
        return all;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Bar ────────────────────────────────────────────────
            _buildTopBar(context),

            // ── Filter Tabs ────────────────────────────────────────────
            _buildFilterTabs(),

            // ── Task List ──────────────────────────────────────────────
            Expanded(
              child: _filteredTasks.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: _filteredTasks.length,
                itemBuilder: (context, index) =>
                    _FullTaskCard(task: _filteredTasks[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/images/app_icon.png',
            width: 36,
            height: 36,
          ),
          UserAvatar(user: MockDataService.currentUser, size: 38),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: List.generate(_filters.length, (i) {
          final isActive = i == _filterIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _filterIndex = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.blue : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _filters[i],
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    color: isActive ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_outline, size: 56, color: AppColors.textLight),
          const SizedBox(height: 12),
          Text(
            'No tasks here!',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Full Task Card ───────────────────────────────────────────────────────────
class _FullTaskCard extends StatelessWidget {
  final Task task;
  const _FullTaskCard({required this.task});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => TaskDetailScreen(task: task)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Top row: avatar + title + new badge ─────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserAvatar(user: task.assignedUser, size: 44),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              task.title,
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          if (task.isNew) ...[
                            const SizedBox(width: 8),
                            const NewBadge(),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Assigned by ${task.createdByUser?.fullName ?? 'Unknown'} · ${task.createdByUser?.role?.roleName ?? ''}',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ── Description ──────────────────────────────────────────
            if (task.description != null)
              Text(
                task.description!,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            const SizedBox(height: 12),

            // ── Status + Priority chips ──────────────────────────────
            Row(
              children: [
                StatusChip(label: task.status?.statusName ?? 'To Do'),
                const SizedBox(width: 8),
                PriorityChip(priority: task.priority),
                const Spacer(),
                if (task.subtaskCount > 0)
                  Text(
                    '${task.subtaskCount} subtasks',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(height: 1),
            const SizedBox(height: 12),

            // ── Dates row ────────────────────────────────────────────
            Row(
              children: [
                _DateInfo(
                  label: 'Start From',
                  value: 'Not Specified',
                  valueColor: AppColors.textSecondary,
                ),
                const SizedBox(width: 24),
                _DateInfo(
                  label: 'End At',
                  value: task.deadline != null
                      ? formatDeadline(task.deadline)
                      : 'Not Specified',
                  valueColor: task.isOverdue
                      ? AppColors.overdue
                      : AppColors.textPrimary,
                ),
                const Spacer(),
                // Attachments
                if (task.attachmentCount > 0)
                  Row(
                    children: [
                      const Icon(Icons.attach_file, size: 14, color: AppColors.textSecondary),
                      Text(
                        ' ${task.attachmentCount} Attachments',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DateInfo extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _DateInfo({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: AppColors.blue,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: valueColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

