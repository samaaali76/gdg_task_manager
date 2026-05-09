import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

// ─── STATUS CHIP ─────────────────────────────────────────────────────────────
class StatusChip extends StatelessWidget {
  final String label;
  const StatusChip({super.key, required this.label});

  Color get _bgColor {
    switch (label.toLowerCase()) {
      case 'to do': return AppColors.toDo;
      case 'in progress': return AppColors.inProgress;
      case 'blocked': return AppColors.blocked;
      case 'done': return AppColors.done;
      case 'overdue': return AppColors.overdue.withOpacity(0.15);
      default: return AppColors.textLight;
    }
  }

  Color get _textColor {
    switch (label.toLowerCase()) {
      case 'to do': return Colors.white;
      case 'in progress': return Colors.white;
      case 'blocked': return Colors.white;
      case 'done': return Colors.white;
      case 'overdue': return AppColors.overdue;
      default: return Colors.white;
    }
  }

  bool get _isOutlined => label.toLowerCase() == 'overdue';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _isOutlined ? Colors.transparent : _bgColor,
        border: _isOutlined
            ? Border.all(color: AppColors.overdue, width: 1.5)
            : null,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: _textColor,
        ),
      ),
    );
  }
}

// ─── PRIORITY CHIP ───────────────────────────────────────────────────────────
class PriorityChip extends StatelessWidget {
  final String priority;
  const PriorityChip({super.key, required this.priority});

  Color get _color {
    switch (priority.toLowerCase()) {
      case 'urgent': return AppColors.urgent;
      case 'high': return AppColors.yellow;
      case 'normal': return AppColors.normal;
      default: return AppColors.textLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.flag, size: 13, color: _color),
        const SizedBox(width: 3),
        Text(
          priority,
          style: GoogleFonts.poppins(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: _color,
          ),
        ),
      ],
    );
  }
}

// ─── USER AVATAR ─────────────────────────────────────────────────────────────
class UserAvatar extends StatelessWidget {
  final User? user;
  final double size;
  final String? initials;

  const UserAvatar({super.key, this.user, this.size = 36, this.initials});

  static const List<Color> _colors = [
    AppColors.blue,
    AppColors.green,
    AppColors.red,
    AppColors.yellow,
    Color(0xFF9C27B0),
    Color(0xFF00BCD4),
  ];

  Color get _bgColor {
    final id = user?.userId ?? 0;
    return _colors[id % _colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _bgColor,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        initials ?? user?.initials ?? '?',
        style: GoogleFonts.poppins(
          fontSize: size * 0.35,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}

// ─── NEW BADGE ────────────────────────────────────────────────────────────────
class NewBadge extends StatelessWidget {
  const NewBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.newBadge,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        'NEW',
        style: GoogleFonts.poppins(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

// ─── SECTION HEADER ──────────────────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String? trailingText;
  final VoidCallback? onTrailingTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.trailingText,
    this.onTrailingTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        if (trailingText != null)
          GestureDetector(
            onTap: onTrailingTap,
            child: Text(
              trailingText!,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.blue,
              ),
            ),
          ),
      ],
    );
  }
}

// ─── GDGLOGO WIDGET ──────────────────────────────────────────────────────────
class GdgLogo extends StatelessWidget {
  final double size;
  const GdgLogo({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.divider, width: 1.5),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/app_icon.png',
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

// ─── CUSTOM BOTTOM NAV BAR ───────────────────────────────────────────────────
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home_rounded,
                isActive: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _NavItem(
                icon: Icons.check_circle_outline,
                activeIcon: Icons.check_circle,
                isActive: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _NavItem(
                icon: Icons.group_outlined,
                activeIcon: Icons.group,
                isActive: currentIndex == 2,
                onTap: () => onTap(2),
              ),
              _NavItem(
                icon: Icons.person_outline,
                activeIcon: Icons.person,
                isActive: currentIndex == 3,
                onTap: () => onTap(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        height: 60,
        child: Center(
          child: isActive
              ? Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.blue.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(activeIcon, color: AppColors.blue, size: 24),
          )
              : Icon(icon, color: AppColors.textLight, size: 24),
        ),
      ),
    );
  }
}

// ─── TASK COUNT PILL ─────────────────────────────────────────────────────────
class TaskCountPill extends StatelessWidget {
  final int count;
  final String label;
  final Color color;

  const TaskCountPill({
    super.key,
    required this.count,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          '• $count ${count == 1 ? "Task" : "Tasks"}',
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

// ─── DATE FORMATTER UTIL ─────────────────────────────────────────────────────
String formatDeadline(DateTime? date) {
  if (date == null) return 'Not Specified';
  return DateFormat('MMM d, h:mm a').format(date);
}

String formatShortDate(DateTime? date) {
  if (date == null) return '-';
  return DateFormat('MMM d').format(date);
}