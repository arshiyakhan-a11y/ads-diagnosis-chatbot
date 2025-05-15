
import 'package:chatbot/selfassesment/selfassesment.dart';
import 'package:flutter/material.dart';

import '../chatbot/pages/chat_page.dart';
void main() {
  runApp(depressionself());
}
class depressionself extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Depression Self-Assessment',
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
      ["I do not feel sad", "I feel sad", "I am sad all the time and I can't snap out of it", "I am so sad and unhappy that I can't stand it"],
    ),
    Question(
      2,
      ["I am not particularly discouraged about the future", "I feel discouraged about the future", "I feel I have nothing to look forward to", "I feel the future is hopeless and that things cannot improve"],
    ),
    Question(
      3,
      ["I do not feel like a failure", "I feel I have failed more than the average person", "As I look back on my life, all I can see is a lot of failures", "I feel I am a complete failure as a person"],
    ),
    Question(
      4,
      ["I get as much satisfaction out of things as I used to", "I don't enjoy things the way I used to", "I don't get real satisfaction out of anything anymore", "I am dissatisfied or bored with everything"],
    ),
    Question(
      5,
      ["I don't feel particularly guilty", "I feel guilty a good part of the time", "I feel quite guilty most of the time", "I feel guilty all of the time"],
    ),
   Question(
      6,
      ["I don't feel I am being punished", "I feel I may be punished", "I expect to be punished", "I feel I am being punished"],
    ),
    Question(
      7,
      ["I don't feel disappointed in myself", "I am disappointed in myself", "I am disgusted with myself", "I hate myself"],
    ),
   Question(
      8,
      ["I don't feel I am any worse than anybody else", "I am critical of myself for my weaknesses or mistakes", "I blame myself all the time for my faults", "I blame myself for everything bad that happens"],
    ),
   Question(
      9,
      ["I don't have any thoughts of killing myself", "I have thoughts of killing myself, but I would not carry them out", "I would like to kill myself", "I would kill myself if I had the chance"],
    ),
    Question(
      10,
      ["I don't cry any more than usual", "I cry more now than I used to", "I cry all the time now", "I used to be able to cry, but now I can't cry even though I want to"],
    ),
    Question(
      11,
      ["I am no more irritated by things than I ever was", "I am slightly more irritated now than usual", "I am quite annoyed or irritated a good deal of the time", "I feel irritated all the time"],
    ),
    Question(
      12,
      ["I have not lost interest in other people", "I am less interested in other people than I used to be", "I have lost most of my interest in other people", "I have lost all of my interest in other people"],
    ),
    Question(
      13,
      ["I make decisions about as well as I ever could", "I put off making decisions more than I used to", "I have greater difficulty in making decisions more than I used to", "I can't make decisions at all anymore"],
    ),
    Question(
      14,
      ["I don't feel that I look any worse than I used to", "I am worried that I am looking old or unattractive", "I feel there are permanent changes in my appearance that make me look unattractive", "I believe that I look ugly"],
    ),
     Question(
      15,
      ["I can work about as well as before", "It takes an extra effort to get started at doing something", "I have to push myself very hard to do anything", "I can't do any work at all"],
    ),
    Question(
      16,
      ["I can sleep as well as usual", "I don't sleep as well as I used to", "I wake up 1-2 hours earlier than usual and find it hard to get back to sleep", "I wake up several hours earlier than I used to and cannot get back to sleep"],
    ),
      Question(
      17,
      ["I don't get more tired than usual", "I get tired more easily than I used to", "I get tired from doing almost anything", "I am too tired to do anything"],
    ),
   Question(
      18,
      ["My appetite is no worse than usual", "My appetite is not as good as it used to be", "My appetite is much worse now", "I have no appetite at all anymore"],
    ),
    Question(
      19,
      ["I haven't lost much weight, if any, lately", "I have lost more than five pounds", "I have lost more than ten pounds", "I have lost more than fifteen pounds"],
    ),
    Question(
      20,
      ["I am no more worried about my health than usual", "I am worried about physical problems like aches, pains, upset stomach, or constipation", "I am very worried about physical problems and it's hard to think of much else", "I am so worried about my physical problems that I cannot think of anything else"],
    ),
   Question(
      21,
      ["I have not noticed any recent change in my interest in sex", "I am less interested in sex than I used to be", "I have almost no interest in sex", "I have lost interest in sex completely"],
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
          'Depression Self-Assessment',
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
            onPressed: () { Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Selfass()), // Replace NextScreen() with the actual name of your next screen widget
            );
            },
          ),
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
                                  'Beck Depression Score: ${calculateBeckAnxietyScore()}',
                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.0),
                            Text(
                              getDepressionLevel(calculateBeckAnxietyScore()),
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

  String getDepressionLevel(int score) {
    if (score >= 1 && score <= 10) {
      return 'These ups and downs are considered normal';
    } else if (score >= 11 && score <= 16) {
      return 'Mild mood disturbance';
    } else if (score >= 17 && score <= 20) {
      return 'Borderline clinical depression';
    } else if (score >= 21 && score <= 30) {
      return 'Moderate depression';
    } else if (score >= 31 && score <= 40) {
      return 'Severe depression';
    } else if (score > 40) {
      return 'Extreme depression';
    } else {
      return 'Invalid Score';
    }
  }
}





class Question {
  final int id;
  final List<String> options;
  Question(this.id, this.options);
}














