import 'package:flutter/material.dart';
import 'package:myapp/models/chat_model.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  ChatScreenState createState() => ChatScreenState();
}

class ChatScreenState extends State<ChatScreen> {
  final List<Chat> chats = [
    Chat(
      id: '1',
      name: 'Priya',
      lastMessage: 'Hey, how are you?',
      avatar: 'https://randomuser.me/api/portraits/women/2.jpg',
      time: '10:30 AM',
      isUnread: true,
    ),
    Chat(
      id: '2',
      name: 'Rahul',
      lastMessage: 'See you tomorrow!',
      avatar: 'https://randomuser.me/api/portraits/men/1.jpg',
      time: 'Yesterday',
      isUnread: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(chat.avatar),
            ),
            title: Text(chat.name),
            subtitle: Text(chat.lastMessage),
            trailing: Column(
              children: [
                Text(chat.time),
                if (chat.isUnread)
                  const CircleAvatar(
                    radius: 4,
                    backgroundColor: Colors.green,
                  )
              ],
            ),
            onTap: () {},
          );
        },
      ),
    );
  }
}
