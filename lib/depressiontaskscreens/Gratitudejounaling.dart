import 'package:chatbot/depressiontask.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../anxietytask.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferences.getInstance();
  runApp(GratitudeJournaling());
}

class GratitudeJournaling extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gratitude Journaling',
      color: Colors.white,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.purple,
            titleTextStyle: TextStyle(color: Colors.white),
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: GratitudeJournalingPage(),
    );
  }
}

class Gratitude {
  final String content;
  final DateTime dateTime;

  Gratitude({required this.content, required this.dateTime});
}

class GratitudeJournalingPage extends StatefulWidget {
  @override
  _GratitudeJournalingPageState createState() => _GratitudeJournalingPageState();
}

class _GratitudeJournalingPageState extends State<GratitudeJournalingPage> {
  TextEditingController _gratitudeController = TextEditingController();
  List<Gratitude> _savedGratitudes = [];

  @override
  void initState() {
    super.initState();
    _loadSavedGratitudes();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadSavedGratitudes(); // Reload saved gratitudes when dependencies change
  }

  _loadSavedGratitudes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? gratitudeStrings = prefs.getStringList('saved_gratitudes');
    if (gratitudeStrings != null) {
      setState(() {
        _savedGratitudes = gratitudeStrings.map((gratitudeString) {
          List<String> parts = gratitudeString.split(',');
          return Gratitude(
            content: parts[1],
            dateTime: DateTime.parse(parts[2]),
          );
        }).toList();
      });
    }
  }

  _saveGratitude(String gratitude) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final DateTime now = DateTime.now();
    final Gratitude newGratitude = Gratitude(content: gratitude, dateTime: now);
    setState(() {
      _savedGratitudes.insert(0, newGratitude);
    });
    List<String> gratitudeStrings = _savedGratitudes.map((gratitude) {
      return ',${gratitude.content},${gratitude.dateTime.toIso8601String()}';
    }).toList();
    prefs.setStringList('saved_gratitudes', gratitudeStrings);
  }

  _deleteGratitude(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedGratitudes.removeAt(index);
    });
    List<String> gratitudeStrings = _savedGratitudes.map((gratitude) {
      return ',${gratitude.content},${gratitude.dateTime.toIso8601String()}';
    }).toList();
    prefs.setStringList('saved_gratitudes', gratitudeStrings);
  }

  _editGratitude(int index) {
    String newContent = _savedGratitudes[index].content;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Edit Gratitude"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                onChanged: (value) {
                  newContent = value;
                },
                decoration: InputDecoration(
                  hintText: 'Write your Gratitude here...',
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
                _updateGratitude(index, newContent);
                Navigator.of(context).pop();
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }

  _updateGratitude(int index, String newContent) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedGratitudes[index] = Gratitude(
        content: newContent,
        dateTime: _savedGratitudes[index].dateTime,
      );
    });
    List<String> gratitudeStrings = _savedGratitudes.map((gratitude) {
      return ',${gratitude.content},${gratitude.dateTime.toIso8601String()}';
    }).toList();
    prefs.setStringList('saved_gratitudes', gratitudeStrings);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gratitude Journaling'), // Add the app bar title
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Depressiontask(),
              ),
            );
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _gratitudeController,
              decoration: InputDecoration(
                hintText: 'Write your Gratitude here...',
              ),
              maxLines: null,
            ),
            SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                String gratitude = _gratitudeController.text;
                if (gratitude.isNotEmpty) {
                  _saveGratitude(gratitude);
                  _gratitudeController.clear();
                } else {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("Error"),
                        content: Text("Please enter your Gratitude."),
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
                'Save',
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
              ),
            ),
            SizedBox(height: 40.0),
            Text(
              'Saved:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                fontSize: 18.0,
              ),
            ),
            SizedBox(height: 10.0),
            Expanded(
              child: ListView.builder(
                itemCount: _savedGratitudes.length,
                itemBuilder: (context, index) {
                  final gratitude = _savedGratitudes[index];
                  return Card(
                    color: Colors.white,
                    child: ListTile(
                      title: Text(
                        gratitude.content,
                        style: TextStyle(fontSize: 16.0, color: Colors.black),
                      ),
                      subtitle: Text(
                        DateFormat('yyyy-MM-dd HH:mm').format(gratitude.dateTime),
                        style: TextStyle(fontSize: 16.0, fontStyle: FontStyle.italic, color: Colors.black),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () {
                              _editGratitude(index);
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () {
                              _deleteGratitude(index);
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
