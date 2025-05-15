import 'package:chatbot/selfassesment/selfassesment.dart';
import 'package:flutter/material.dart';

import '../chatbot/pages/chat_page.dart';

void main() {
  runApp(anxietyself());
}

class anxietyself extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Anxiety Self-Assessment',
      theme: ThemeData(
        primaryColor: Colors.purple, // Set primary color to purple
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _formKey = GlobalKey<FormState>();
  bool _showResults = false;
  List<Question> _questions = [
    Question(
      1,
      ["I do not feel numbness or tingling", "I mildly feel numbness or tingling but it doesn’t bother me much", "I moderately feel numbness or tingling and it wasn’t pleasant", "I severely feel numbness or tingling and it bothered me a lot"],
    ),
    Question(
      2,
      ["I do not experience feeling hot", "I mildly experience feeling hot but it doesn’t bother me much", "I moderately experience feeling hot and it wasn’t pleasant", "I severely experience feeling hot and it bothered me a lot"],
    ),
    Question(
      3,
      ["I do not feel wobbliness in legs", "I mildly experience wobbliness in legs but it doesn’t bother me much", "I moderately experience wobbliness in legs and it wasn’t pleasant", "I severely experience wobbliness in legs and it bothered me a lot"],
    ),
    Question(
      4,
      ["I am able to relax", "I am mildly unable to relax but it doesn’t bother me much", "I am moderately unable to relax and it wasn’t pleasant", "I am severely unable to relax and it bothered me a lot"],
    ),
    Question(
      5,
      ["I do not have a fear of the worst happening", "I mildly have a fear of the worst happening but it doesn’t bother me much", "I moderately have a fear of the worst and it is not pleasant at times", "I severely have a fear of the worst and it bothers me a lot"],
    ),
    Question(
      6,
      ["I do not feel dizziness or lightheadedness", "I mildly feel dizziness or lightheadedness but it doesn’t bother me much", "I moderately feel dizziness or lightheadedness and it doesn’t feel pleasant at times", "I severely feel dizziness or lightheadedness and it bothers me a lot"],
    ),
    Question(
      7,
      ["I do not feel my heart pounding/racing", "I mildly feel my heart pounding/racing but it doesn’t bother me much", "I moderately feel my heart pounding/racing and it doesn’t feel pleasant at times", "I severely feel my heart pounding/racing and it bothers me a lot"],
    ),
    Question(
      8,
      ["I do not feel unsteady", "I mildly feel unsteady but it doesn’t bother me much", "I moderately feel unsteady and it doesn’t feel pleasant at times", "I severely feel unsteady and it bothers me a lot"],
    ),
    Question(
      9,
      ["I do not feel terrified or afraid", "I mildly feel terrified or afraid but it doesn’t bother me much", "I moderately feel terrified or afraid and it doesn’t feel pleasant at times", "I severely feel terrified or afraid and it bothers me a lot"],
    ),
    Question(
      10,
      ["I do not feel nervous", "I mildly feel nervous but it doesn’t bother me much", "I moderately feel nervous and it doesn’t feel pleasant at times", "I severely feel nervous and it bothers me a lot"],
    ),
    Question(
      11,
      ["I do not have a feeling of choking", "I mildly have a feeling of choking but it doesn’t bother me much", "I moderately have a feeling of choking and it doesn’t feel pleasant at times", "I severely have a feeling of choking and it bothers me a lot"],
    ),
    Question(
      12,
      ["I do not experience hands trembling", "I mildly experience hands trembling but it doesn’t bother me much", "I moderately experience hands trembling and it doesn’t feel pleasant at times", "I severely experience hands trembling and it bothers me a lot"],
    ),
    Question(
      13,
      ["I do not feel shaky/unsteady", "I mildly feel shaky/unsteady but it doesn’t bother me much", "I moderately feel shaky/unsteady and it doesn’t feel pleasant at times", "I severely feel shaky/unsteady and it bothers me a lot"],
    ),
    Question(
      14,
      ["I do not have a fear of losing control", "I mildly have a fear of losing control but it doesn’t bother me much", "I moderately have a fear of losing control and it doesn’t feel pleasant at times", "I severely have a fear of losing control and it bothers me a lot"],
    ),
    Question(
      15,
      ["I do not have difficulty in breathing", "I mildly have difficulty in breathing but it doesn’t bother me much", "I moderately have difficulty in breathing and it doesn’t feel pleasant at times", "I severely have difficulty in breathing and it bothers me a lot"],
    ),
    Question(
      16,
      ["I do not have a fear of dying", "I mildly have a fear of dying but it doesn’t bother me much", "I moderately have a fear of dying and it doesn’t feel pleasant at times", "I severely have a fear of dying and it bothers me a lot"],
    ),
    Question(
      17,
      ["I do not feel scared", "I mildly feel scared but it doesn’t bother me much", "I moderately feel scared and it doesn’t feel pleasant at times", "I severely feel scared and it bothers me a lot"],
    ),
    Question(
      18,
      ["I do not experience indigestion", "I mildly experience indigestion but it doesn’t bother me much", "I moderately experience indigestion and it doesn’t feel pleasant at times", "I severely experience indigestion and it bothers me a lot"],
    ),
    Question(
      19,
      ["I do not feel faint/lightheaded", "I mildly feel faint/lightheaded but it doesn’t bother me much", "I moderately feel faint/lightheaded and it doesn’t feel pleasant at times", "I severely feel faint/lightheaded and it bothers me a lot"],
    ),
    Question(
      20,
      ["I do not have face flushed", "I mildly have face flushed but it doesn’t bother me much", "I moderately have face flushed and it doesn’t feel pleasant at times", "I severely have face flushed and it bothers me a lot"],
    ),
    Question(
      21,
      ["I do not have hot/cold sweats", "I mildly have hot/cold sweats but it doesn’t bother me much", "I moderately hot/cold sweats and it doesn’t feel pleasant at times", "I severely have hot/cold sweats and it bothers me a lot"],
    ),
    // Add other questions here
  ];
  int _currentQuestionIndex = 0;
  Map<int, int> _questionScores = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Anxiety Self-Assessment',
          style: TextStyle(color: Colors.white), // Change app bar title font color to white
        ),
        backgroundColor: Colors.purple, // Change app bar color to purple
        iconTheme: IconThemeData(color: Colors.white), // Change icon color to white
        leading: _showResults || _currentQuestionIndex == 0
            ? null
            : IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              _currentQuestionIndex--;
            });
          },
        ),
        actions: _showResults
            ? [
          IconButton(
            icon: Icon(Icons.home),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (
                      context) => const Selfass()), // Replace NextScreen() with the actual name of your next screen widget
                );
              }),
        ]
            : [
          IconButton(
            icon: Icon(Icons.arrow_forward),
            onPressed: () {
              setState(() {
                _currentQuestionIndex++;
              });
            },
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start, // Align questions to left
            children: [
              if (_showResults) // Show results section
                Container(
                  height: MediaQuery.of(context).size.height * 0.7, // Set container height
                  child: Center(
                    child: Card(
                      elevation: 4.0,
                      margin: EdgeInsets.all(16.0),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.assessment), // Add icon before the result
                                SizedBox(width: 8.0),
                                Text(
                                  'Beck Anxiety Score: ${calculateBeckAnxietyScore()}',
                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.0),
                            Text(
                              getAnxietyLevel(calculateBeckAnxietyScore()),
                              style: TextStyle(fontSize: 18.0),
                            ),
                            SizedBox(height: 16.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      _showResults = false;
                                      _currentQuestionIndex = 0;
                                      _questionScores.clear();
                                    });
                                  },
                                  child: Text('Retry', style: TextStyle(color: Colors.white)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.purple, // Purple button color
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () { Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const Selfass()), // Replace NextScreen() with the actual name of your next screen widget
                                  );
                                  },
                                  child: Text('Back', style: TextStyle(color: Colors.white)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.purple, // Purple button color
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () { Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => ChatPage()), // Replace NextScreen() with the actual name of your next screen widget
                                  );
                                  },
                                  child: Text('Chatbot', style: TextStyle(color: Colors.white)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.purple, // Purple button color
                                  ),
                                ),


                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              if (!_showResults)
                Column(
                  children: [
                    buildQuestionCard(_questions[_currentQuestionIndex]),
                    SizedBox(height: 16.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Add this line
                      children: [
                        if (_currentQuestionIndex > 0)
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _currentQuestionIndex--;
                              });
                            },
                            child: Text('Previous', style: TextStyle(color: Colors.white)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple, // Purple button color
                            ),
                          ),
                        if (_currentQuestionIndex < _questions.length - 1)
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _currentQuestionIndex++;
                              });
                            },
                            child: Text('Next', style: TextStyle(color: Colors.white)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple, // Purple button color
                            ),
                          ),
                        if (_currentQuestionIndex == _questions.length - 1)
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _showResults = true;
                              });
                            },
                            child: Text('Finish', style: TextStyle(color: Colors.white)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple, // Purple button color
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildQuestionCard(Question question) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      margin: EdgeInsets.symmetric(vertical: 16.0), // Add margin for spacing
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 2),
            blurRadius: 4.0,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start, // Align text to left
        children: [
          Text(
            'Question ${question.id}',
            style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.0),
          Column(
            children: question.options.map((option) {
              int score = question.options.indexOf(option);
              return RadioListTile(
                title: Text(
                  option,
                  textAlign: TextAlign.left, // Align text to left
                ),
                value: score,
                groupValue: _questionScores.containsKey(question.id) ? _questionScores[question.id] : null,
                onChanged: (value) {
                  setState(() {
                    _questionScores[question.id] = value as int;
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  int calculateBeckAnxietyScore() {
    int totalScore = 0;
    _questionScores.forEach((questionId, score) {
      totalScore += score;
    });
    return totalScore;
  }

  String getAnxietyLevel(int score) {
    if (score >= 0 && score <= 21) {
      return 'Low anxiety';
    } else if (score >= 22 && score <= 35) {
      return 'Moderate anxiety';
    } else {
      return 'Potentially concerning levels of anxiety';
    }
  }
}

class Question {
  final int id;
  final List<String> options;
  Question(this.id, this.options);
}














