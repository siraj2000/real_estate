import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/chat_provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = context.watch<ChatProvider>().conversations;
    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: chats
            .map(
              (c) => ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(c.senderAvatar),
                ),
                title: Text(c.senderName),
                subtitle: Text('${c.subject}\n${c.preview}', maxLines: 2),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(c.time, style: const TextStyle(fontSize: 12)),
                    if (c.unreadCount > 0)
                      CircleAvatar(
                        radius: 10,
                        child: Text(
                          '${c.unreadCount}',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
