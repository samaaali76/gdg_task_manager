// ─── ROLE MODEL ─────────────────────────────────────────────────────────────
class Role {
  final int roleId;
  final String roleName;

  const Role({required this.roleId, required this.roleName});

  factory Role.fromMap(Map<String, dynamic> map) =>
      Role(roleId: map['RoleID'], roleName: map['RoleName']);

  Map<String, dynamic> toMap() => {'RoleID': roleId, 'RoleName': roleName};

  static const List<Role> defaults = [
    Role(roleId: 1, roleName: 'Chapter Leader'),
    Role(roleId: 2, roleName: 'Project Management'),
    Role(roleId: 3, roleName: 'Committee Head'),
    Role(roleId: 4, roleName: 'Member'),
  ];
}

// ─── COMMITTEE MODEL ─────────────────────────────────────────────────────────
class Committee {
  final int committeeId;
  final String committeeName;

  const Committee({required this.committeeId, required this.committeeName});

  factory Committee.fromMap(Map<String, dynamic> map) =>
      Committee(committeeId: map['CommitteeID'], committeeName: map['CommitteeName']);

  Map<String, dynamic> toMap() =>
      {'CommitteeID': committeeId, 'CommitteeName': committeeName};

  static const List<Committee> defaults = [
    Committee(committeeId: 1, committeeName: 'Media'),
    Committee(committeeId: 2, committeeName: 'Tech'),
    Committee(committeeId: 3, committeeName: 'HR'),
    Committee(committeeId: 4, committeeName: 'PR'),
  ];
}

// ─── TRACK MODEL ─────────────────────────────────────────────────────────────
class Track {
  final int trackId;
  final String trackName;
  final int committeeId;

  const Track({required this.trackId, required this.trackName, required this.committeeId});

  factory Track.fromMap(Map<String, dynamic> map) => Track(
    trackId: map['TrackID'],
    trackName: map['TrackName'],
    committeeId: map['CommitteeID'],
  );

  Map<String, dynamic> toMap() =>
      {'TrackID': trackId, 'TrackName': trackName, 'CommitteeID': committeeId};

  static const List<Track> defaults = [
    Track(trackId: 1, trackName: 'AI', committeeId: 2),
    Track(trackId: 2, trackName: 'Cybersecurity', committeeId: 2),
    Track(trackId: 3, trackName: 'Flutter', committeeId: 2),
    Track(trackId: 4, trackName: 'Web', committeeId: 2),
  ];
}

// ─── USER MODEL ──────────────────────────────────────────────────────────────
class User {
  final int userId;
  final String fullName;
  final String email;
  final String passwordHash;
  final int roleId;
  final int committeeId;
  final int? trackId;
  final DateTime createdAt;

  // Joined fields (not stored in DB but useful for display)
  final Role? role;
  final Committee? committee;
  final Track? track;

  const User({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.passwordHash,
    required this.roleId,
    required this.committeeId,
    this.trackId,
    required this.createdAt,
    this.role,
    this.committee,
    this.track,
  });

  String get firstName => fullName.split(' ').first;
  String get initials {
    final parts = fullName.split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return parts[0][0].toUpperCase();
  }

  factory User.fromMap(Map<String, dynamic> map) => User(
    userId: map['UserID'],
    fullName: map['FullName'],
    email: map['Email'],
    passwordHash: map['PasswordHash'],
    roleId: map['RoleID'],
    committeeId: map['CommitteeID'],
    trackId: map['TrackID'],
    createdAt: DateTime.parse(map['CreatedAt']),
  );

  Map<String, dynamic> toMap() => {
    'UserID': userId,
    'FullName': fullName,
    'Email': email,
    'PasswordHash': passwordHash,
    'RoleID': roleId,
    'CommitteeID': committeeId,
    'TrackID': trackId,
    'CreatedAt': createdAt.toIso8601String(),
  };
}

// ─── TASK STATUS MODEL ───────────────────────────────────────────────────────
class TaskStatus {
  final int statusId;
  final String statusName;

  const TaskStatus({required this.statusId, required this.statusName});

  factory TaskStatus.fromMap(Map<String, dynamic> map) =>
      TaskStatus(statusId: map['StatusID'], statusName: map['StatusName']);

  Map<String, dynamic> toMap() => {'StatusID': statusId, 'StatusName': statusName};

  static const List<TaskStatus> defaults = [
    TaskStatus(statusId: 1, statusName: 'To Do'),
    TaskStatus(statusId: 2, statusName: 'In Progress'),
    TaskStatus(statusId: 3, statusName: 'Blocked'),
    TaskStatus(statusId: 4, statusName: 'Done'),
  ];
}

// ─── TASK PRIORITY ENUM ──────────────────────────────────────────────────────
enum TaskPriority { urgent, high, normal, low }

extension TaskPriorityExtension on TaskPriority {
  String get label {
    switch (this) {
      case TaskPriority.urgent: return 'Urgent';
      case TaskPriority.high: return 'High';
      case TaskPriority.normal: return 'Normal';
      case TaskPriority.low: return 'Low';
    }
  }

  static TaskPriority fromString(String value) {
    switch (value.toLowerCase()) {
      case 'urgent': return TaskPriority.urgent;
      case 'high': return TaskPriority.high;
      case 'normal': return TaskPriority.normal;
      default: return TaskPriority.low;
    }
  }
}

// ─── TASK MODEL ──────────────────────────────────────────────────────────────
class Task {
  final int taskId;
  final String title;
  final String? description;
  final int assignedTo;
  final int createdBy;
  final int committeeId;
  final int? trackId;
  final int statusId;
  final String priority;
  final DateTime? deadline;
  final DateTime createdAt;

  // Joined fields for display
  final User? assignedUser;
  final User? createdByUser;
  final Committee? committee;
  final Track? track;
  final TaskStatus? status;
  final List<Task>? subtasks;
  final int attachmentCount;

  const Task({
    required this.taskId,
    required this.title,
    this.description,
    required this.assignedTo,
    required this.createdBy,
    required this.committeeId,
    this.trackId,
    required this.statusId,
    this.priority = 'Normal',
    this.deadline,
    required this.createdAt,
    this.assignedUser,
    this.createdByUser,
    this.committee,
    this.track,
    this.status,
    this.subtasks,
    this.attachmentCount = 0,
  });

  TaskPriority get priorityEnum => TaskPriorityExtension.fromString(priority);

  bool get isOverdue =>
      deadline != null && deadline!.isBefore(DateTime.now()) && statusId != 4;

  bool get isNew =>
      DateTime.now().difference(createdAt).inDays < 2;

  int get subtaskCount => subtasks?.length ?? 0;

  factory Task.fromMap(Map<String, dynamic> map) => Task(
    taskId: map['TaskID'],
    title: map['Title'],
    description: map['Description'],
    assignedTo: map['AssignedTo'],
    createdBy: map['CreatedBy'],
    committeeId: map['CommitteeID'],
    trackId: map['TrackID'],
    statusId: map['StatusID'],
    priority: map['Priority'] ?? 'Normal',
    deadline: map['Deadline'] != null ? DateTime.parse(map['Deadline']) : null,
    createdAt: DateTime.parse(map['CreatedAt']),
  );

  Map<String, dynamic> toMap() => {
    'TaskID': taskId,
    'Title': title,
    'Description': description,
    'AssignedTo': assignedTo,
    'CreatedBy': createdBy,
    'CommitteeID': committeeId,
    'TrackID': trackId,
    'StatusID': statusId,
    'Priority': priority,
    'Deadline': deadline?.toIso8601String(),
    'CreatedAt': createdAt.toIso8601String(),
  };
}

// ─── TASK LOG MODEL ──────────────────────────────────────────────────────────
class TaskLog {
  final int logId;
  final int taskId;
  final String actionType;
  final int performedBy;
  final DateTime timestamp;

  // Joined
  final User? performer;

  const TaskLog({
    required this.logId,
    required this.taskId,
    required this.actionType,
    required this.performedBy,
    required this.timestamp,
    this.performer,
  });

  factory TaskLog.fromMap(Map<String, dynamic> map) => TaskLog(
    logId: map['LogID'],
    taskId: map['TaskID'],
    actionType: map['ActionType'],
    performedBy: map['PerformedBy'],
    timestamp: DateTime.parse(map['Timestamp']),
  );

  Map<String, dynamic> toMap() => {
    'LogID': logId,
    'TaskID': taskId,
    'ActionType': actionType,
    'PerformedBy': performedBy,
    'Timestamp': timestamp.toIso8601String(),
  };
}

// ─── NOTIFICATION MODEL ──────────────────────────────────────────────────────
class AppNotification {
  final int notificationId;
  final int userId;
  final String message;
  final DateTime createdAt;
  bool isRead;

  AppNotification({
    required this.notificationId,
    required this.userId,
    required this.message,
    required this.createdAt,
    this.isRead = false,
  });

  factory AppNotification.fromMap(Map<String, dynamic> map) => AppNotification(
    notificationId: map['NotificationID'],
    userId: map['UserID'],
    message: map['Message'],
    createdAt: DateTime.parse(map['CreatedAt']),
    isRead: map['IsRead'] ?? false,
  );
}

// ─── COMMITTEE STATS MODEL (for Teams screen) ────────────────────────────────
class CommitteeStats {
  final Committee committee;
  final String nextDueTitle;
  final DateTime? nextDueDate;
  final int totalTasks;
  final int totalEvents;
  final int totalMeetings;
  final int todoCount;
  final int inProgressCount;
  final int blockedCount;
  final int doneCount;
  final int overdueCount;
  final List<User> leaders;

  const CommitteeStats({
    required this.committee,
    required this.nextDueTitle,
    this.nextDueDate,
    required this.totalTasks,
    required this.totalEvents,
    required this.totalMeetings,
    required this.todoCount,
    required this.inProgressCount,
    required this.blockedCount,
    required this.doneCount,
    required this.overdueCount,
    required this.leaders,
  });
}
