import 'package:chatbot/home.dart';
import 'package:chatbot/suggestion%20system/pages/chat_page.dart';
import 'package:flutter/material.dart';

import 'lib/api/motivationalvideos.dart';
import 'lib/brainrelaxing/RelaxingSoundsScreen.dart';

void main() {
  runApp(MotivationalApp());
}

class MotivationalApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blogs',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.purple,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  void _showMotivationalQuotes(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MotivationalQuotesScreen()),
    );
  }

  void _showSuggestionSystem(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SuggestionSystemScreen()),
    );
  }

  void _showChatbotVideoCoach(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ChatbotVideoCoachScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Homepage()),
            );
          },
          tooltip: 'Back',
        ),
        title: Text('Blogs'),
        actions: [
          IconButton(
            icon: Icon(Icons.format_quote),
            onPressed: () => _showMotivationalQuotes(context),
            tooltip: 'Motivational Quotes',
          ),
          IconButton(
              icon: Icon(Icons.lightbulb),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Suggestion()),
                );
              })
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset('assets/blog.png'),
              SizedBox(height: 20),
              Text(
                'Welcome to the Blogs!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),

              SizedBox(height: 30),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Icon(Icons.video_chat,
                          size: 40, color: Colors.purpleAccent),
                      SizedBox(height: 10),
                      Text(
                        'AI Video Coach',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Get personalized motivation through daily AI-generated videos based on your mood.',
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12),
                      ElevatedButton.icon(
                        icon: Icon(Icons.play_circle_fill, color: Colors.white),
                        label: Text('Launch Coach', style: TextStyle(color: Colors.white)),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => TrendingVideoScreen()),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                        ),
                      ),


                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Icon(Icons.video_chat,
                          size: 40, color: Colors.purpleAccent),
                      SizedBox(height: 10),
                      Text(
                        'AI brainrelaxing Coach',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Get personalized brain relaxing sounds through daily AI-generated videos based on your mood.',
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12),
                      ElevatedButton.icon(
                        icon: Icon(Icons.play_circle_fill, color: Colors.white),
                        label: Text('Launch Coach', style: TextStyle(color: Colors.white)),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => RelaxingSoundsScreen()),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                        ),
                      ),


                    ],
                  ),
                ),
              ), ],
          ),
        ),
      ),
    );
  }
}

class MotivationalQuotesScreen extends StatelessWidget {
  final List<String> quotes = [
    "You don’t have to control your thoughts. You just have to stop letting them control you. — Dan Millman",
    "You, yourself, as much as anybody in the entire universe, deserve your love and affection. — Buddha",
    "If you want to conquer the anxiety of life, live in the moment, live in the breath. — Amit Ray",
    "Do not let your difficulties fill you with anxiety, after all it is only in the darkest nights that stars shine more brightly. — Ali Ibn Abi Talib",
    "Nothing diminishes anxiety faster than action. — Walter Anderson",
    "Sometimes the people around you won’t understand your journey. They don’t need to, it’s not for them. — Joubert Botha",
    "You are not alone. You are seen. I am with you. You are not alone. — Shonda Rhimes",
    "Just when the caterpillar thought the world was over, it became a butterfly. — Anonymous",
    "Tough times never last, but tough people do. — Robert H. Schuller",
    "There is hope, even when your brain tells you there isn’t. — John Green",
    "Mental health…is not a destination, but a process. It’s about how you drive, not where you’re going. — Noam Shpancer",
    "Promise me you’ll always remember: You’re braver than you believe, and stronger than you seem, and smarter than you think. — A.A. Milne",
    "Out of suffering have emerged the strongest souls; the most massive characters are seared with scars. — Kahlil Gibran",
    "Success is not final, failure is not fatal: It is the courage to continue that counts. — Winston Churchill",
    "Believe you can and you're halfway there. — Theodore Roosevelt",
    "The only limit to our realization of tomorrow will be our doubts of today. — Franklin D. Roosevelt",
    "It does not matter how slowly you go as long as you do not stop. — Confucius",
    "You are never too old to set another goal or to dream a new dream. — C.S. Lewis",
    "The future belongs to those who believe in the beauty of their dreams. — Eleanor Roosevelt",
    "In the middle of every difficulty lies opportunity. — Albert Einstein",
    "The only way to do great work is to love what you do. — Steve Jobs",
    "The best way to predict the future is to create it. — Peter Drucker",
    "Success is not the key to happiness. Happiness is the key to success. If you love what you are doing, you will be successful. — Albert Schweitzer",
    "Your time is limited, don't waste it living someone else's life. — Steve Jobs",
    "You miss 100% of the shots you don’t take. — Wayne Gretzky",
    "The only person you should try to be better than is the person you were yesterday. — Anonymous",
    "Everything you’ve ever wanted is on the other side of fear. — George Addair",
    "Don’t watch the clock; do what it does. Keep going. — Sam Levenson",
    "The only way to achieve the impossible is to believe it is possible. — Charles Kingsleigh",
    "Dream big and dare to fail. — Norman Vaughan",
    "The journey of a thousand miles begins with one step. — Lao Tzu",
    "Our greatest glory is not in never falling, but in rising every time we fall. — Confucius",
    "Life is what happens when you’re busy making other plans. — John Lennon",
    "Don’t count the days, make the days count. — Muhammad Ali",
    "It always seems impossible until it’s done. — Nelson Mandela",
    "What you get by achieving your goals is not as important as what you become by achieving your goals. — Zig Ziglar",
    "Life is 10% what happens to us and 90% how we react to it. — Charles R. Swindoll",
    "The only person you are destined to become is the person you decide to be. — Ralph Waldo Emerson",
    "The road to success and the road to failure are almost exactly the same. — Colin R. Davis",
    "Don’t let yesterday take up too much of today. — Will Rogers",
    "Opportunities don't happen, you create them. — Chris Grosser",
    "I attribute my success to this: I never gave or took any excuse. — Florence Nightingale",
    "You don’t have to be great to start, but you have to start to be great. — Zig Ziglar",
    "The best revenge is massive success. — Frank Sinatra",
    "If you are not willing to risk the usual, you will have to settle for the ordinary. — Jim Rohn",
    "The best time to plant a tree was 20 years ago. The second best time is now. — Chinese Proverb",
    "You can't fall if you don't climb. But there's no joy in living your whole life on the ground. — Unknown"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Motivational Quotes'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Back',
        ),
      ),
      body: ListView.builder(
        itemCount: quotes.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                quotes[index],
                style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
              ),
            ),
          );
        },
      ),
    );
  }
}

class SuggestionSystemScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Suggestion System'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Back',
        ),
      ),
      body: Center(
        child: Text('Here is the suggestion system...'),
      ),
    );
  }
}
class ChatbotVideoCoachScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AI Chatbot Video Coach'),
        iconTheme: IconThemeData(color: Colors.white), // <- this sets the icon (button) color
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Back',
        ),
        backgroundColor: Colors.purple, // ensure AppBar background contrasts white icons
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Center(
        child: Text(
          'Video Coach Coming Soon!',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
