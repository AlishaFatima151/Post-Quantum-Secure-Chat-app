import 'package:flutter/material.dart';
import '../theme.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  final DateTime? time;

  const MessageBubble({super.key, required this.text, required this.isMe, this.time});

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(14);
    final bubbleDecoration = BoxDecoration(
      color: isMe ? null : AppTheme.chatBubble,
      gradient: isMe ? const LinearGradient(colors: [AppTheme.accent, AppTheme.primary]) : null,
      borderRadius: borderRadius,
      boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.06), blurRadius: 8, offset: const Offset(2, 4))],
    );

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.78),
        decoration: bubbleDecoration,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(text, style: TextStyle(color: isMe ? Colors.white : Colors.white, fontSize: 15)),
          if (time != null)
            Padding(padding: const EdgeInsets.only(top: 6), child: Text('${time!.hour.toString().padLeft(2,'0')}:${time!.minute.toString().padLeft(2,'0')}', style: TextStyle(color: Colors.white70, fontSize: 11))),
        ]),
      ),
    );
  }
}
