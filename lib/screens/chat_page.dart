import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _input = TextEditingController();
  final _scrollController = ScrollController();
  late List<ChatMessage> _messages;

  @override
  void initState() {
    super.initState();
    _messages = [
      ChatMessage(
        text:
            'Hello — I’m the hospital support assistant. I can help with admissions, room availability, billing, departments, and ambulances.',
        isPatient: false,
        sentAt: DateTime.now(),
      ),
    ];
  }

  @override
  void dispose() {
    _input.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send([String? suggestion]) {
    final text = (suggestion ?? _input.text).trim();
    if (text.isEmpty) return;
    final controller = HospitalScope.read(context);
    setState(() {
      _messages.add(
        ChatMessage(text: text, isPatient: true, sentAt: DateTime.now()),
      );
      _messages.add(
        ChatMessage(
          text: controller.assistantReply(text),
          isPatient: false,
          sentAt: DateTime.now(),
        ),
      );
    });
    _input.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Patient support'),
            Text(
              'Hospital assistant · online',
              style: TextStyle(
                color: AppTheme.success,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            color: AppTheme.warning.withValues(alpha: .08),
            child: const Text(
              'For life-threatening emergencies, call your local emergency number. This chat is not medical advice.',
              style: TextStyle(fontSize: 11, color: AppTheme.ink),
            ),
          ),
          Expanded(
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
              children: [
                ..._messages.map((message) => _ChatBubble(message: message)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children:
                      [
                            'How many rooms are free?',
                            'Ambulance availability',
                            'How does billing work?',
                          ]
                          .map(
                            (text) => ActionChip(
                              label: Text(text),
                              onPressed: () => _send(text),
                            ),
                          )
                          .toList(),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFE8EDF3))),
              ),
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      minLines: 1,
                      maxLines: 4,
                      onSubmitted: (_) => _send(),
                      decoration: const InputDecoration(
                        hintText: 'Ask a hospital question...',
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _send,
                    style: IconButton.styleFrom(
                      backgroundColor: AppTheme.navy,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});
  final ChatMessage message;
  @override
  Widget build(BuildContext context) {
    final alignment = message.isPatient
        ? Alignment.centerRight
        : Alignment.centerLeft;
    final color = message.isPatient ? AppTheme.navy : Colors.white;
    final textColor = message.isPatient ? Colors.white : AppTheme.ink;
    return Align(
      alignment: alignment,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 330),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
          border: message.isPatient
              ? null
              : Border.all(color: const Color(0xFFE8EDF3)),
        ),
        child: Text(
          message.text,
          style: TextStyle(color: textColor, height: 1.35),
        ),
      ),
    );
  }
}
