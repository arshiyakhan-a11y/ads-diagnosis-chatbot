import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../consts.dart';

class Suggestion extends StatefulWidget {
  const Suggestion({Key? key}) : super(key: key);

  @override
  State<Suggestion> createState() => _SuggestionState();
}

class _SuggestionState extends State<Suggestion> {
  final OpenAI _openAI = OpenAI.instance.build(
    token: OPENAI_API_KEY,
    baseOption: HttpSetup(
      receiveTimeout: const Duration(seconds: 5),
    ),
    enableLog: true,
  );

  final ChatUser _currentUser = ChatUser(id: '1', firstName: 'Hussain', lastName: 'Mustafa');
  final ChatUser _suggestionSystemUser = ChatUser(id: '2', firstName: 'Suggestion', lastName: 'System');

  List<ChatMessage> _messages = <ChatMessage>[];
  List<ChatUser> _typingUsers = <ChatUser>[];

  static const String suggestionMessagesKey = 'suggestion_messages';
  // Define a separate key for chatbot messages if needed
  // static const String chatbotMessagesKey = 'chatbot_messages';

  @override
  void initState() {
    super.initState();
    _loadMessages(suggestionMessagesKey);
    _showIntroductionMessage();
  }

  Future<void> _loadMessages(String key) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? messageStrings = prefs.getStringList(key);

    if (messageStrings != null) {
      setState(() {
        _messages = messageStrings.map((messageString) {
          Map<String, dynamic> messageMap = jsonDecode(messageString);
          return ChatMessage(
            user: messageMap['user']['id'] == _currentUser.id ? _currentUser : _suggestionSystemUser,
            text: messageMap['text'],
            createdAt: DateTime.parse(messageMap['createdAt']),
          );
        }).toList();
      });
    }
  }

  Future<void> _saveMessages(String key) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> messageStrings = _messages.map((message) {
      return jsonEncode({
        'user': {'id': message.user.id},
        'text': message.text,
        'createdAt': message.createdAt.toIso8601String(),
      });
    }).toList();

    await prefs.setStringList(key, messageStrings);
  }

  void _showIntroductionMessage() {
    final introductionMessage = ChatMessage(
      user: _suggestionSystemUser,
      text: "Hi, I'm a suggestion system. You can ask me anything about anything you want!",
      createdAt: DateTime.now(),
    );

    setState(() {
      _messages.insert(0, introductionMessage);
    });

    _saveMessages(suggestionMessagesKey); // Save introduction message
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          'Suggestion System',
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
      _typingUsers.add(_suggestionSystemUser);
    });

    _saveMessages(suggestionMessagesKey); // Save messages after inserting a new one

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
      maxToken: 200
    );

    final response = await _openAI.onChatCompletion(request: request);

    if (response != null) {
      for (var element in response.choices) {
        if (element.message != null) {
          setState(() {
            _messages.insert(
              0,
              ChatMessage(
                user: _suggestionSystemUser,
                createdAt: DateTime.now(),
                text: element.message!.content,
              ),
            );
          });

          _saveMessages(suggestionMessagesKey); // Save messages after receiving a response
        }
      }
    }

    setState(() {
      _typingUsers.remove(_suggestionSystemUser);
    });
  }
}
