import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Define the ChatPage class as a StatefulWidget
class ChatPage extends StatefulWidget {
  @override
  _ChatPageState createState() => _ChatPageState();
}

class ChatMessage {
  final String text;
  final ChatUser user;
  final DateTime createdAt;

  ChatMessage({required this.text, required this.user, required this.createdAt});
}

class ChatUser {
  final String id;
  final String name;

  ChatUser({required this.id, required this.name});
}

class ChatCompleteText {
  final dynamic model;
  final List<Map<String, dynamic>> messages;
  final int maxToken;

  ChatCompleteText({required this.model, required this.messages, required this.maxToken});
}

class _ChatPageState extends State<ChatPage> {
  List<ChatMessage> _messages = [];
  final ChatUser _currentUser = ChatUser(id: '1', name: 'User');
  final ChatUser _adsChatbotUser = ChatUser(id: '2', name: 'Chatbot');
  List<String> _typingUsers = [];
  late OpenAI _openAI; // Assuming you have an OpenAI class for handling requests

  @override
  void initState() {
    super.initState();
    // Load any saved messages (you can implement this method)
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    // Load the saved messages from SharedPreferences
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? savedMessages = prefs.getStringList('saved_messages');
    if (savedMessages != null) {
      for (var message in savedMessages) {
        // Assuming the message is in a specific format (you can parse accordingly)
        _messages.add(ChatMessage(
          text: message.split(',')[1], // Assuming message format: 'user,text'
          user: _currentUser, // Or use the correct user based on the message
          createdAt: DateTime.now(),
        ));
      }
      setState(() {});
    }
  }

  Future<void> _saveMessages() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> messages = _messages.map((message) {
      return '${message.user.id},${message.text}';
    }).toList();
    await prefs.setStringList('saved_messages', messages);
  }

  Future<void> getChatResponse(ChatMessage m) async {
    setState(() {
      _messages.insert(0, m);
      _typingUsers.add(_adsChatbotUser.name);
    });

    _saveMessages(); // Save messages after inserting a new one

    // Insert thoughts into the message history without showing them
    List<Map<String, dynamic>> _messagesHistory = _messages.reversed.map((m) {
      if (m.user.id == _currentUser.id) {
        return {
          'role': 'user',
          'content': m.text,
        };
      } else {
        return {
          'role': 'assistant',
          'content': m.text,
        };
      }
    }).toList();

    // Check if there is any thought recorded to trigger a response
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? savedThoughts = prefs.getStringList('saved_thoughts');
    if (savedThoughts != null && savedThoughts.isNotEmpty) {
      String latestThought = savedThoughts.first.split(',')[1]; // Assuming content is the second part
      // Add the latest thought as the user input for chatbot
      _messagesHistory.add({
        'role': 'user',
        'content': latestThought,
      });
    }

    final request = ChatCompleteText(
      model: Gpt4ChatModel(), // Assuming you have a GPT-4 model
      messages: _messagesHistory,
      maxToken: 200,
    );

    final response = await _openAI.onChatCompletion(request: request);

    if (response != null) {
      for (var element in response.choices) {
        if (element.message != null) {
          setState(() {
            _messages.insert(
              0,
              ChatMessage(
                user: _adsChatbotUser,
                createdAt: DateTime.now(),
                text: element.message!.text, // Use 'text' instead of 'content'
              ),
            );
          });

          _saveMessages(); // Save messages after receiving a response
        }
      }
    }

    setState(() {
      _typingUsers.remove(_adsChatbotUser.name);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chatbot')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              reverse: true,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return ListTile(
                  title: Text(message.text),
                  subtitle: Text(message.user.name),
                );
              },
            ),
          ),
          TextField(
            onSubmitted: (text) {
              final chatMessage = ChatMessage(
                text: text,
                user: _currentUser,
                createdAt: DateTime.now(),
              );
              getChatResponse(chatMessage);
            },
            decoration: InputDecoration(
              labelText: 'Type your message...',
            ),
          ),
        ],
      ),
    );
  }
}

class OpenAI {
  Future<ChatResponse?> onChatCompletion({required ChatCompleteText request}) async {
    // Implement OpenAI API request handling here
    // This is just a placeholder
    return null;
  }
}

class Gpt4ChatModel {}

class ChatResponse {
  final List<Choice> choices;

  ChatResponse({required this.choices});
}

class Choice {
  final ChatMessage? message;

  Choice({this.message});
}
