import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferences.getInstance();
  runApp(RecordThoughtsApp());
}
class RecordThoughtsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Record Your Thoughts',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.purple,
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: RecordThoughtsPage(),
    );
  }
}
class Thought {
  final String title;
  final String content;
  final DateTime dateTime;
  Thought({required this.title, required this.content, required this.dateTime});
}
class RecordThoughtsPage extends StatefulWidget {
  @override
  _RecordThoughtsPageState createState() => _RecordThoughtsPageState();
}

class _RecordThoughtsPageState extends State<RecordThoughtsPage> {
  TextEditingController _titleController = TextEditingController();
  TextEditingController _thoughtController = TextEditingController();
  List<Thought> _savedThoughts = [];
  @override
  void initState() {
    super.initState();
    _loadSavedThoughts();
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadSavedThoughts(); // Reload saved thoughts when dependencies change
  }
  _loadSavedThoughts() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? thoughtStrings = prefs.getStringList('saved_thoughts');
    if (thoughtStrings != null) {
      setState(() {
        _savedThoughts = thoughtStrings.map((thoughtString) {
          List<String> parts = thoughtString.split(',');
          return Thought(
            title: parts[0],
            content: parts[1],
            dateTime: DateTime.parse(parts[2]),
          );
        }).toList();
      });
    }
  }
  _saveThought(String title, String thought) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final DateTime now = DateTime.now();
    final Thought newThought = Thought(title: title, content: thought, dateTime: now);
    setState(() {
      _savedThoughts.insert(0, newThought);
    });
    List<String> thoughtStrings = _savedThoughts.map((thought) {
      return '${thought.title},${thought.content},${thought.dateTime.toIso8601String()}';
    }).toList();
    prefs.setStringList('saved_thoughts', thoughtStrings);
  }
  _deleteThought(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedThoughts.removeAt(index);
    });
    List<String> thoughtStrings = _savedThoughts.map((thought) {
      return '${thought.title},${thought.content},${thought.dateTime.toIso8601String()}';
    }).toList();
    prefs.setStringList('saved_thoughts', thoughtStrings);
  }

  _updateThought(int index, String newTitle, String newContent) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedThoughts[index] = Thought(
        title: newTitle,
        content: newContent,
        dateTime: _savedThoughts[index].dateTime,
      );
    });
    List<String> thoughtStrings = _savedThoughts.map((thought) {
      return '${thought.title},${thought.content},${thought.dateTime.toIso8601String()}';
    }).toList();
    prefs.setStringList('saved_thoughts', thoughtStrings);
  }
  _editThought(int index) {
    String newTitle = _savedThoughts[index].title;
    String newContent = _savedThoughts[index].content;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Edit Thought"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                onChanged: (value) {
                  newTitle = value;
                },
                decoration: InputDecoration(
                  hintText: 'Title',
                ),
                controller: TextEditingController(text: newTitle),
              ),
              TextField(
                onChanged: (value) {
                  newContent = value;
                },
                decoration: InputDecoration(
                  hintText: 'Write your thoughts here...',
                ),
                maxLines: null,
                controller: TextEditingController(text: newContent),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                _updateThought(index, newTitle, newContent);
                Navigator.of(context).pop();
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: AppBar(
          title: Text(
            'Record Your Thoughts',
            style: TextStyle(color: Colors.white), // Set text color to white
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back ,color: Colors.white,),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Homepage(),
                ),
              );
            },
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'Title',
              ),
            ),
            SizedBox(height: 10.0),
            TextField(
              controller: _thoughtController,
              decoration: InputDecoration(
                hintText: 'Write your thoughts here...',
              ),
              maxLines: null,
            ),
            SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                String title = _titleController.text;
                String thought = _thoughtController.text;
                if (title.isNotEmpty && thought.isNotEmpty) {
                  _saveThought(title, thought);
                  _titleController.clear();
                  _thoughtController.clear();
                } else {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("Error"),
                        content: Text("Please enter both title and thought."),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text("OK"),
                          ),
                        ],
                      );
                    },
                  );
                }
              },
              child: Text(
                'Save Thought',
                style: TextStyle(color: Colors.white), // Set text color to white
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple, // Set background color to purple
              ),
            ),
            SizedBox(height: 40.0),
            Text(
              'Saved Thoughts:',
              style: TextStyle(
                fontWeight: FontWeight.bold,fontStyle: FontStyle.italic,
                fontSize: 18.0,
              ),
            ),
            SizedBox(height: 10.0),
            Expanded(
              child: ListView.builder(
                itemCount: _savedThoughts.length,
                itemBuilder: (context, index) {
                  final thought = _savedThoughts[index];
                  return Card(
                    color: Colors.white,
                    child: ListTile(
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            thought.title,
                            style: TextStyle(fontSize:16.0 ,fontWeight: FontWeight.bold , color: Colors.black),
                          ),
                          Text(
                            thought.content,
                            style: TextStyle(fontSize: 16.0 ,color: Colors.black),
                          ),
                          Text(
                            DateFormat('yyyy-MM-dd HH:mm').format(thought.dateTime),
                            style: TextStyle(fontSize: 16.0, fontStyle: FontStyle.italic ,color: Colors.black),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () {
                              _editThought(index);
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () {
                              _deleteThought(index);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
