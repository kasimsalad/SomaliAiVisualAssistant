class AiCommand {
  AiCommand({
    required this.action,
    this.target,
    this.query,
    this.reminderText,
    this.reminderTime,
  });

  final String action;
  final String? target;
  final String? query;
  final String? reminderText;
  final String? reminderTime;

  factory AiCommand.fromJson(Map<String, dynamic> json) {
    return AiCommand(
      action: json['action'] as String,
      target: json['target'] as String?,
      query: json['query'] as String?,
      reminderText: json['reminder_text'] as String?,
      reminderTime: json['reminder_time'] as String?,
    );
  }
}

enum SystemAction {
  toggleDarkMode,
  toggleNotifications,
  changeLanguage,
  navigateToTasks,
  navigateToSettings,
  navigateToHistory,
}
