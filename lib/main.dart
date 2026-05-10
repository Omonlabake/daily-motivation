import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Motivation',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int index = 0;

  List<Map<String, String>> quotes = [
    {
      "text": "Don’t dream your life, live your dreams.",
      "author": "Unknown"
    },
    {
      "text":
          "Motivation is what gets you started. Habit is what keeps you going.",
      "author": "Jim Ryun"
    },
    {
      "text":
          "Success is the sum of small efforts repeated day after day.",
      "author": "Leo Robert"
    },
    {
      "text": "Don’t dream your life, live your dreams.",
      "author": "Unknown"
    },
    {
      "text":
          "Motivation is what gets you started. Habit is what keeps you going.",
      "author": "Jim Ryun"
    },
    {
      "text":
          "Motivation is what gets you started. Habit is what keeps you going.",
      "author": "Jim Ryun"
    },
    {
      "text":
          "The only place where success comes before work is in the dictionary.",
      "author": "Vidal Sassoon"
    },
    {
      "text":
          "The only place where success comes before work is in the dictionary.",
      "author": "Vidal Sassoon"
    },
  ];

  List<Map<String, String>> favorites = [];

  void nextQuote() {
    setState(() {
      index = (index + 1) % quotes.length;
    });
  }

  void addFavorite() {
    if (!favorites.contains(quotes[index])) {
      setState(() {
        favorites.add(quotes[index]);
      });
    }
  }

  void goToFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FavoritesPage(favorites: favorites),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daily Motivation"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                elevation: 5,
                color: Colors.white.withOpacity(0.9),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                margin: EdgeInsets.all(20),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        quotes[index]["text"]!,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[900],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "- ${quotes[index]["author"]!}",
                        style: TextStyle(
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                          color: Colors.blueGrey,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: goToFavorites,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                    ),
                    child: Text(
                      "Favorites",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: addFavorite,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                    ),
                    child: Icon(Icons.favorite, color: Colors.white),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: nextQuote,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: Text(
                      "Next",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  final List<Map<String, String>> favorites;

  FavoritesPage({required this.favorites});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Favorites"),
        backgroundColor: Colors.green,
      ),
      body: favorites.isEmpty
          ? Center(
              child: Text(
                "No favorites yet 😢",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    title: Text(
                      favorites[index]["text"]!,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text("- ${favorites[index]["author"]!}"),
                  ),
                );
              },
            ),
    );
  }
}