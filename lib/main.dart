import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  // Helper method to allow child widgets to access the easy toggle
  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  // 6. Use a method to switch between Light and Dark themes.
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 2. Define a global theme using ThemeData.
    // 5. Implement Light Theme and Dark Theme in the same application.
    return MaterialApp(
      title: 'Flutter Theme Lab',
      themeMode: _themeMode,
      // 4. Customize ... using the app theme
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.grey[100], // Scaffold background
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple, // AppBar background
          foregroundColor: Colors.white, // AppBar title text color
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            color: Colors.black87,
            fontSize: 16,
          ), // Default text style
          headlineMedium: TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.amber, // FAB color
          foregroundColor: Colors.black, // FAB icon theme
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.grey[900],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey[850],
          foregroundColor: Colors.white,
          titleTextStyle: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70, fontSize: 16),
          headlineMedium: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.deepPurpleAccent,
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Theme & Scaffold Lab'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    // 3. Apply the theme to a Scaffold that includes: AppBar, Body, FloatingActionButton
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // 8. Ensure all widgets inside the Scaffold inherit styles from the theme.
              Text(
                'Current Theme Mode:',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              // This text inherits bodyMedium from the theme
              const Text(
                'This application demonstrates the use of ThemeData to style widgets globally. '
                'Toggle the theme using the button below or navigate to the Override screen.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ThemeOverrideScreen(),
                    ),
                  );
                },
                child: const Text('Go to Theme Override Screen'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Access the toggle method from the parent state
          MyApp.of(context).toggleTheme();
        },
        tooltip: 'Toggle Theme',
        child: const Icon(Icons.brightness_6),
      ),
    );
  }
}

// 7. Override the theme for one specific screen or Scaffold only.
class ThemeOverrideScreen extends StatelessWidget {
  const ThemeOverrideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Creating a specific theme just for this subtree
    final ThemeData overrideTheme = ThemeData(
      brightness: Brightness.light,
      primaryColor: Colors.teal,
      scaffoldBackgroundColor: Colors.teal[50],
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.pinkAccent,
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(
          color: Colors.teal,
          fontSize: 18,
          fontStyle: FontStyle.italic,
        ),
      ),
      useMaterial3: true,
    );

    return Theme(
      data: overrideTheme,
      child: Scaffold(
        appBar: AppBar(title: const Text('Theme Override')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'This screen overrides the global theme!',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall?.copyWith(color: Colors.teal),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Notice the different background color, App Bar color, and text style specifically defined for this screen wrapper.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Navigator.pop(context);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("I am a Pink FAB!")));
          },
          child: const Icon(Icons.thumb_up),
        ),
      ),
    );
  }
}
