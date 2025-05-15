import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../consts.dart';
class ChatPage extends StatefulWidget {
  const ChatPage({Key? key}) : super(key: key);
  @override
  State<ChatPage> createState() => _ChatPageState();
}
class _ChatPageState extends State<ChatPage> {
  final OpenAI _openAI = OpenAI.instance.build(
    token: OPENAI_API_KEY,
    baseOption: HttpSetup(
      receiveTimeout: const Duration(seconds: 5),
    ),
    enableLog: true,
  );

  final ChatUser _currentUser = ChatUser(id: '1', firstName: 'Hussain', lastName: 'Mustafa');
  final ChatUser _adsChatbotUser = ChatUser(id: '2', firstName: 'ADS', lastName: 'Chatbot');

  List<ChatMessage> _messages = <ChatMessage>[];
  List<ChatUser> _typingUsers = <ChatUser>[];
  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? messageStrings = prefs.getStringList('messages');

    if (messageStrings != null) {
      setState(() {
        _messages = messageStrings.map((messageString) {
          Map<String, dynamic> messageMap = jsonDecode(messageString);
          return ChatMessage(
            user: messageMap['user']['id'] == _currentUser.id ? _currentUser : _adsChatbotUser,
            text: messageMap['text'],
            createdAt: DateTime.parse(messageMap['createdAt']),
          );
        }).toList();
      });
    }
  }

  Future<void> _saveMessages() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> messageStrings = _messages.map((message) {
      return jsonEncode({
        'user': {'id': message.user.id},
        'text': message.text,
        'createdAt': message.createdAt.toIso8601String(),
      });
    }).toList();

    await prefs.setStringList('messages', messageStrings);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          'ADS Chatbot',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: DashChat(
        currentUser: _currentUser,
        typingUsers: _typingUsers,
        messageOptions: const MessageOptions(
          currentUserContainerColor: Colors.black,
          containerColor: Colors.purple,
          textColor: Colors.white,
        ),
        onSend: (ChatMessage m) {
          getChatResponse(m);
        },
        messages: _messages,
      ),
    );
  }

  Future<void> getChatResponse(ChatMessage m) async {
    setState(() {
      _messages.insert(0, m);
      _typingUsers.add(_adsChatbotUser);
    });

    _saveMessages(); // Save messages after inserting a new one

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

    final request = ChatCompleteText(
      model: Gpt4ChatModel(),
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
                text: element.message!.content,
              ),
            );
          });

          _saveMessages(); // Save messages after receiving a response
        }
      }
    }

    setState(() {
      _typingUsers.remove(_adsChatbotUser);
    });
  }
}