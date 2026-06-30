import 'package:flutter/material.dart';
import 'l10n/app_strings.dart';
import 'services/ai_service.dart';
import 'models/ai_command.dart';

void main() {
  runApp(const SomAiApp());
}

class SomAiApp extends StatefulWidget {
  const SomAiApp({super.key});

  @override
  State<SomAiApp> createState() => _SomAiAppState();
}

class _SomAiAppState extends State<SomAiApp> {
  ThemeMode _themeMode = ThemeMode.system;
  String _language = 'so';

  void toggleTheme() => setState(
    () => _themeMode = _themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark,
  );
  void setLanguage(String lang) => setState(() => _language = lang);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SomAI',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.blue,
      ),
      themeMode: _themeMode,
      home: ChatScreen(
        language: _language,
        onToggleTheme: toggleTheme,
        onLanguageChange: setLanguage,
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  final String language;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final Function(String) onLanguageChange;

  const ChatScreen({
    super.key,
    required this.language,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onLanguageChange,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  final AiService _aiService = AiService();
  bool _isLoading = false;

  void _handleSend() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    _controller.clear();
    setState(() {
      _messages.add({'text': text, 'isUser': true});
      _isLoading = true;
    });

    final response = await _aiService.processMessage(
      text,
      language: widget.language,
      darkMode: widget.isDarkMode,
      notifications: true,
      taskCount: 0,
    );

    if (response.systemAction == SystemAction.toggleDarkMode) {
      widget.onToggleTheme();
    }

    if (response.command != null) {
      await _aiService.executeCommand(
        response.command!,
        language: widget.language,
      );
    }

    setState(() {
      _messages.add({'text': response.text, 'isUser': false});
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(widget.language);
    return Scaffold(
      appBar: AppBar(
        title: Text(strings.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () =>
                widget.onLanguageChange(widget.language == 'so' ? 'en' : 'so'),
          ),
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: msg['isUser']
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: msg['isUser']
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      msg['text'],
                      style: TextStyle(
                        color: msg['isUser'] ? Colors.white : null,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading) const LinearProgressIndicator(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: strings.messageHint,
                      border: const OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _handleSend(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _handleSend,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
