import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Simulate a check for logged-in status (replace with actual logic)
  bool _isLoggedIn = false;

  // Example functions for button presses (replace with actual navigation/logic)
  void _getStarted() {
    debugPrint('Get Started button pressed');
    // TODO: Implement navigation to signup/login screen
  }

  void _continueAsGuest() {
    debugPrint('Continue as Guest button pressed');
    // TODO: Implement navigation to the main game screen
  }

  void _howToPlay() {
    debugPrint('How to Play button pressed');
    // TODO: Implement navigation to the rules/how-to-play screen
  }

  void _skip() {
    debugPrint('Skip button pressed');
    // TODO: Implement navigation to the main game screen for logged-in users
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Optional: Add an AppBar with a Skip button for logged-in users
      appBar: _isLoggedIn
          ? AppBar(
              actions: [
                TextButton(
                  onPressed: _skip,
                  child: const Text('Skip'),
                ),
              ],
            )
          : null,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // App Logo/Title
            const Icon(
              Icons.emoji_events, // Example icon (Trophy)
              size: 80.0,
              color: Colors.amber,
            ),
            Text(
              'Quiz Master',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 8.0),
            // Tagline
            Text(
              'Turn Your Knowledge Into Cash',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 32.0),
            // Optional: Hero Image/Animation (Placeholder)
            Container(
              height: 150.0,
              color: Colors.grey[300], // Placeholder for an image/animation
              child: const Center(child: Text('Hero Image/Animation')),
            ),
            const SizedBox(height: 32.0),
            // Buttons
            ElevatedButton(
              onPressed: _getStarted,
              child: const Text('Get Started'),
            ),
            const SizedBox(height: 16.0),
            OutlinedButton(
              onPressed: _continueAsGuest,
              child: const Text('Continue as Guest'),
            ),
            const SizedBox(height: 24.0),
            // How to Play link
            TextButton(
              onPressed: _howToPlay,
              child: const Text('How to Play'),
            ),
          ],
        ),
      ),
    );
  }
}
