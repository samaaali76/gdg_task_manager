import '../models/models.dart';

/// MockDataService simulates what would come from the SQL Server backend.
/// In production, replace these with actual API/database calls.
class MockDataService {
  // ── Current logged-in user ──────────────────────────────────────────────
  static final User currentUser = User(
    userId: 5,
    fullName: 'Maya Johnson',
    email: 'maya@gdg.com',
    passwordHash: '',
    roleId: 4,
    committeeId: 2,
    trackId: 1,
    createdAt: DateTime(2024, 1, 15),
    role: const Role(roleId: 4, roleName: 'Member'),
    committee: const Committee(committeeId: 2, committeeName: 'Tech'),
    track: const Track(trackId: 1, trackName: 'AI', committeeId: 2),
  );

  // ── Sample Users ────────────────────────────────────────────────────────
  static final List<User> users = [
    currentUser,
    User(
      userId: 1,
      fullName: 'Priya Singh',
      email: 'priya@gdg.com',
      passwordHash: '',
      roleId: 3,
      committeeId: 2,
      trackId: null,
      createdAt: DateTime(2023, 9, 1),
      role: const Role(roleId: 3, roleName: 'Committee Head'),
      committee: const Committee(committeeId: 2, committeeName: 'Tech'),
    ),
    User(
      userId: 2,
      fullName: 'Lina Park',
      email: 'lina@gdg.com',
      passwordHash: '',
      roleId: 3,
      committeeId: 1,
      trackId: null,
      createdAt: DateTime(2023, 9, 1),
      role: const Role(roleId: 3, roleName: 'Committee Head'),
      committee: const Committee(committeeId: 1, committeeName: 'Media'),
    ),
    User(
      userId: 3,
      fullName: 'Ahmed Hassan',
      email: 'ahmed@gdg.com',
      passwordHash: '',
      roleId: 4,
      committeeId: 2,
      trackId: 1,
      createdAt: DateTime(2024, 2, 10),
      role: const Role(roleId: 4, roleName: 'Member'),
      committee: const Committee(committeeId: 2, committeeName: 'Tech'),
      track: const Track(trackId: 1, trackName: 'AI', committeeId: 2),
    ),
  ];

  // ── Sample Tasks ────────────────────────────────────────────────────────
  static final List<Task> tasks = [
    Task(
      taskId: 1,
      title: 'Assignment AI workshop',
      description: 'Organize slides, examples, and speaker notes for the April 28 workshop.',
      assignedTo: 5,
      createdBy: 1,
      committeeId: 2,
      trackId: 1,
      statusId: 2, // In Progress
      priority: 'Urgent',
      deadline: DateTime(2026, 4, 28, 17, 0),
      createdAt: DateTime(2026, 4, 20),
      assignedUser: currentUser,
      createdByUser: users[1],
      committee: const Committee(committeeId: 2, committeeName: 'Tech'),
      track: const Track(trackId: 1, trackName: 'AI', committeeId: 2),
      status: const TaskStatus(statusId: 2, statusName: 'In Progress'),
      attachmentCount: 1,
      subtasks: [
        Task(
          taskId: 11,
          title: 'See Session\'s Recored',
          description: 'Session\'s link',
          assignedTo: 5,
          createdBy: 1,
          committeeId: 2,
          trackId: 1,
          statusId: 4,
          priority: 'Normal',
          createdAt: DateTime(2026, 4, 20),
        ),
        Task(
          taskId: 12,
          title: 'Write Python Code',
          description: 'Code\'s Description',
          assignedTo: 5,
          createdBy: 1,
          committeeId: 2,
          trackId: 1,
          statusId: 1,
          priority: 'Normal',
          createdAt: DateTime(2026, 4, 20),
        ),
        Task(
          taskId: 13,
          title: 'Solve Quiz',
          description: 'Quiz\'s link',
          assignedTo: 5,
          createdBy: 1,
          committeeId: 2,
          trackId: 1,
          statusId: 1,
          priority: 'Normal',
          createdAt: DateTime(2026, 4, 20),
        ),
      ],
    ),
    Task(
      taskId: 2,
      title: 'Design poster for meetup',
      description: 'Organize slides, examples, and speaker notes for the April 28 workshop.',
      assignedTo: 5,
      createdBy: 2,
      committeeId: 1,
      trackId: null,
      statusId: 1, // To Do
      priority: 'Normal',
      deadline: DateTime(2026, 5, 2, 17, 0),
      createdAt: DateTime(2026, 4, 25),
      assignedUser: currentUser,
      createdByUser: users[2],
      committee: const Committee(committeeId: 1, committeeName: 'Media'),
      status: const TaskStatus(statusId: 1, statusName: 'To Do'),
      attachmentCount: 0,
      subtasks: [],
    ),
  ];

  // ── Upcoming Deadlines ──────────────────────────────────────────────────
  static final List<Map<String, dynamic>> upcomingDeadlines = [
    {'date': 'Apr 28', 'title': 'Assignment AI workshop'},
    {'date': 'May 2', 'title': 'Meetup Poster'},
    {'date': 'May 4', 'title': 'Monthly Meeting'},
  ];

  // ── Committee Stats ─────────────────────────────────────────────────────
  static final List<CommitteeStats> committeeStats = [
    CommitteeStats(
      committee: const Committee(committeeId: 1, committeeName: 'Media'),
      nextDueTitle: 'AI Workshop',
      nextDueDate: DateTime(2026, 4, 30),
      totalTasks: 10,
      totalEvents: 5,
      totalMeetings: 2,
      todoCount: 0,
      inProgressCount: 1,
      blockedCount: 3,
      doneCount: 5,
      overdueCount: 1,
      leaders: [users[2]],
    ),
    CommitteeStats(
      committee: const Committee(committeeId: 2, committeeName: 'Tech'),
      nextDueTitle: 'AI Workshop',
      nextDueDate: DateTime(2026, 4, 30),
      totalTasks: 15,
      totalEvents: 8,
      totalMeetings: 6,
      todoCount: 1,
      inProgressCount: 0,
      blockedCount: 2,
      doneCount: 10,
      overdueCount: 2,
      leaders: [users[1]],
    ),
  ];

  // ── Notifications ───────────────────────────────────────────────────────
  static final List<AppNotification> notifications = [
    AppNotification(
      notificationId: 1,
      userId: 5,
      message: 'A new task has been assigned to you: Assignment AI workshop',
      createdAt: DateTime(2026, 4, 20, 9, 0),
    ),
    AppNotification(
      notificationId: 2,
      userId: 5,
      message: 'Deadline reminder: Assignment AI workshop is due tomorrow',
      createdAt: DateTime(2026, 4, 27, 8, 0),
      isRead: true,
    ),
  ];
}
