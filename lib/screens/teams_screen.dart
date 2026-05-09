import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../utils/mock_data.dart';
import '../widgets/common_widgets.dart';

class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = MockDataService.committeeStats;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Bar ────────────────────────────────────────────────
            _buildTopBar(),

            // ── Committee List ─────────────────────────────────────────
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: stats.length,
                itemBuilder: (context, index) =>
                    _CommitteeCard(stats: stats[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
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
}

// ─── Committee Card ───────────────────────────────────────────────────────────
class _CommitteeCard extends StatelessWidget {
  final CommitteeStats stats;
  const _CommitteeCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          // ── Committee title + next due ──────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${stats.committee.committeeName} Committee',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    // Track info
                    Text(
                      stats.committee.committeeName == 'Tech'
                          ? 'AI'
                          : 'Social & Branding Lab',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              // Next due box
              if (stats.nextDueDate != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            size: 12,
                            color: AppColors.overdue,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Next due:',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: AppColors.overdue,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '${DateFormat('MMM d').format(stats.nextDueDate!)} · ${stats.nextDueTitle}',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),

          // ── Leaders list ────────────────────────────────────────
          ...stats.leaders.map(
                (l) => Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text(
                '${l.fullName} · ${l.role?.roleName ?? 'Leader'}',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // ── Stats row ────────────────────────────────────────────
          Row(
            children: [
              _StatDot(count: stats.totalTasks, label: 'Tasks', color: AppColors.blue),
              const SizedBox(width: 6),
              _StatDot(count: stats.totalEvents, label: 'Events', color: AppColors.green),
              const SizedBox(width: 6),
              _StatDot(count: stats.totalMeetings, label: 'Meetings', color: AppColors.yellow),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 14),

          // ── Status breakdown ─────────────────────────────────────
          _buildStatusBreakdown(stats),
        ],
      ),
    );
  }

  Widget _buildStatusBreakdown(CommitteeStats stats) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StatusColumn(
          label: 'To Do',
          count: stats.todoCount,
          color: AppColors.toDo,
        ),
        _StatusColumn(
          label: 'In Progress',
          count: stats.inProgressCount,
          color: AppColors.inProgress,
        ),
        _StatusColumn(
          label: 'Blocked',
          count: stats.blockedCount,
          color: AppColors.blocked,
        ),
        _StatusColumn(
          label: 'Done',
          count: stats.doneCount,
          color: AppColors.done,
        ),
        _StatusColumn(
          label: 'Overdue',
          count: stats.overdueCount,
          color: AppColors.overdue,
          isOutlined: true,
        ),
      ],
    );
  }
}

class _StatDot extends StatelessWidget {
  final int count;
  final String label;
  final Color color;

  const _StatDot({
    required this.count,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          '$count $label',
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _StatusColumn extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  final bool isOutlined;

  const _StatusColumn({
    required this.label,
    required this.count,
    required this.color,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isOutlined ? Colors.transparent : color,
            border: isOutlined ? Border.all(color: color, width: 1.5) : null,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: isOutlined ? color : Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '· $count ${count == 1 ? "Task" : "Tasks"}',
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

