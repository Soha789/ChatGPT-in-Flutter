import 'package:flutter/material.dart';

void main() {
  runApp(const ChatGPTCloneApp());
}

class ChatGPTCloneApp extends StatelessWidget {
  const ChatGPTCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ChatGPT Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ChatScreen(),
    );
  }
}

// ✔ Pre-made Q/A for offline chatbot
final Map<String, String> predefinedQA = {
  "what is flutter":
      "Flutter is a UI toolkit made by Google to build apps for Android, iOS, web, and desktop with a single codebase.",
  "who made you": "I am a ChatGPT clone made by Soha in Flutter!",
  "what is ai":
      "AI stands for Artificial Intelligence. It means making computers smart enough to think and learn like humans.",
  "hello": "Hi Soha! How can I help you today?",
  "how are you": "I am always good and ready to chat!",
  "what is dart":
      "Dart is a programming language created by Google. Flutter apps are written in Dart.",
  "what is your name": "My name is ChatGPT Clone!",
  "who is soha":
      "Soha is a creative kid who builds papercraft Transformers and Flutter apps!",
};

// ✔ Message model
class Message {
  final String text;
  final bool isUser;

  Message({required this.text, required this.isUser});
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [];
  final TextEditingController _controller = TextEditingController();

  String getAnswer(String question) {
    final lower = question.toLowerCase().trim();

    for (var key in predefinedQA.keys) {
      if (lower.contains(key)) {
        return predefinedQA[key]!;
      }
    }

    return "I don't know this answer yet 😅\nBut Soha can add it in main.dart!";
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(Message(text: text, isUser: true));
    });

    _controller.clear();

    final reply = getAnswer(text);

    setState(() {
      _messages.add(Message(text: reply, isUser: false));
    });
  }

  Widget _buildMessageBubble(Message msg) {
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        decoration: BoxDecoration(
          color: msg.isUser ? Colors.blue : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          msg.text,
          style: TextStyle(
            color: msg.isUser ? Colors.white : Colors.black,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ChatGPT Clone (Offline)"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _messages.length,
              itemBuilder: (context, index) =>
                  _buildMessageBubble(_messages[index]),
            ),
          ),
          SafeArea(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration:
                        const InputDecoration(hintText: "Ask something..."),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _sendMessage,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
