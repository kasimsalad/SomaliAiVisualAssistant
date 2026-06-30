import '../models/ai_command.dart';
import '../l10n/app_strings.dart';

class LocalIntent {
  LocalIntent({
    required this.confidence,
    required this.text,
    this.command,
    this.systemAction,
  });

  final double confidence;
  final String text;
  final AiCommand? command;
  final SystemAction? systemAction;
}

class IntentProcessor {
  LocalIntent process({
    required String message,
    required String language,
    required bool darkMode,
    required bool notifications,
    required int taskCount,
  }) {
    final msg = message.toLowerCase();
    final strings = AppStrings(language);

    // Navigation & System Controls
    if (msg.contains('dark mode') || msg.contains('madow')) {
      return LocalIntent(
        confidence: 1.0,
        text: darkMode ? strings.darkModeOff() : strings.darkModeOn(),
        systemAction: SystemAction.toggleDarkMode,
      );
    }

    if (msg.contains('settings') || msg.contains('dejinta')) {
      return LocalIntent(
        confidence: 1.0,
        text: strings.navigatedTo(strings.settings),
        systemAction: SystemAction.navigateToSettings,
      );
    }

    // App Launching
    if (msg.contains('youtube')) {
      return LocalIntent(
        confidence: 0.9,
        text: strings.navigatedTo('YouTube'),
        command: AiCommand(action: 'open_app', target: 'YouTube'),
      );
    }

    if (msg.contains('google') ||
        msg.contains('search') ||
        msg.contains('raadi')) {
      return LocalIntent(
        confidence: 0.8,
        text: strings.navigatedTo('Google'),
        command: AiCommand(
          action: 'web_search',
          query: message.replaceAll(RegExp(r'search|raadi|google'), '').trim(),
        ),
      );
    }

    // Help
    if (msg.contains('help') ||
        msg.contains('caawi') ||
        msg.contains('waxaad qaban')) {
      return LocalIntent(confidence: 1.0, text: strings.helpText());
    }

    // Default fallback
    return LocalIntent(confidence: 0.1, text: strings.greeting());
  }
}
