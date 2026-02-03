// Imports Flutter material widgets used to build the app UI
import 'package:flutter/material.dart';

// This is where the app starts running
void main() {
  // Starts the app using the MyApp widget
  runApp(const MyApp());
}

// Main app widget
// This widget does not change while the app runs
class MyApp extends StatelessWidget {
  // Constructor for MyApp
  const MyApp({super.key});

  // Builds the main structure of the app
  @override
  Widget build(BuildContext context) {
    // MaterialApp is the main container for the app
    return const MaterialApp(
      // Removes the debug banner from the screen
      debugShowCheckedModeBanner: false,

      // Sets the first screen of the app
      home: LoginScreen(),
    );
  }
}

// LoginScreen is a stateful widget because user input changes
class LoginScreen extends StatefulWidget {
  // Constructor for LoginScreen
  const LoginScreen({super.key});

  // Creates the state object for LoginScreen
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// This class holds the data and logic for the login screen
class _LoginScreenState extends State<LoginScreen> {
  // Controller to read username input
  final TextEditingController usernameController = TextEditingController();

  // Controller to read password input
  final TextEditingController passwordController = TextEditingController();

  // Hardcoded correct username
  final String correctUsername = 'admin';

  // Hardcoded correct password
  final String correctPassword = '12345';

  // Boolean to hide or show password text
  bool hidePassword = true;

  // Function that runs when login button is pressed
  void handleLogin() {
    // Gets the entered username and removes extra spaces
    final String enteredUsername = usernameController.text.trim();

    // Gets the entered password
    final String enteredPassword = passwordController.text;

    // Checks if username and password match the correct values
    if (enteredUsername == correctUsername &&
        enteredPassword == correctPassword) {
      // If correct, move to the home screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );
    } else {
      // If incorrect, show an error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login failed: Wrong username or password'),
        ),
      );
    }
  }

  // Clears the username and password fields
  void clearFields() {
    // Clears username text
    usernameController.clear();

    // Clears password text
    passwordController.clear();
  }

  // Cleans up controllers when screen is removed
  @override
  void dispose() {
    // Frees username controller from memory
    usernameController.dispose();

    // Frees password controller from memory
    passwordController.dispose();

    // Calls parent dispose
    super.dispose();
  }

  // Builds the login screen UI
  @override
  Widget build(BuildContext context) {
    // Scaffold provides basic screen layout
    return Scaffold(
      // Allows the screen to move up when keyboard appears (helps prevent overflow)
      resizeToAvoidBottomInset: true,

      // Top bar of the screen
      appBar: AppBar(
        // Title shown at the top
        title: const Text('First Login Screen - CS 403'),
      ),

      // Makes the screen scrollable so the keyboard does not cause pixel overflow
      body: SingleChildScrollView(
        // Adds space around the content
        child: Padding(
          // Padding size
          padding: const EdgeInsets.all(16.0),

          // Column places widgets vertically
          child: Column(
            children: [
              // Adds space at the top
              const SizedBox(height: 30),

              // Username input field
              TextField(
                // Connects text field to username controller
                controller: usernameController,

                // Adds label and border
                decoration: const InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                ),
              ),

              // Adds vertical space
              const SizedBox(height: 15),

              // Password input field
              TextField(
                // Connects text field to password controller
                controller: passwordController,

                // Hides password text if true
                obscureText: hidePassword,

                // Adds label, border, and eye icon
                decoration: InputDecoration(
                  // Label shown for password field
                  labelText: 'Password',

                  // Border around the input
                  border: const OutlineInputBorder(),

                  // Eye icon button to show/hide password
                  suffixIcon: IconButton(
                    // Shows different icon based on hidePassword value
                    icon: Icon(
                      hidePassword ? Icons.visibility_off : Icons.visibility,
                    ),

                    // Runs when eye icon is pressed
                    onPressed: () {
                      // Updates the UI
                      setState(() {
                        // Switches hide/show password
                        hidePassword = !hidePassword;
                      });
                    },
                  ),
                ),
              ),

              // Adds vertical space
              const SizedBox(height: 20),

              // Login button container
              SizedBox(
                // Makes button full width
                width: double.infinity,

                // Login button
                child: ElevatedButton(
                  // Runs login logic when pressed
                  onPressed: handleLogin,

                  // Button text
                  child: const Text('Login'),
                ),
              ),

              // Adds vertical space
              const SizedBox(height: 10),

              // Clear button container
              SizedBox(
                // Makes button full width
                width: double.infinity,

                // Clear button
                child: OutlinedButton(
                  // Clears input fields when pressed
                  onPressed: clearFields,

                  // Button text
                  child: const Text('Clear'),
                ),
              ),

              // Adds vertical space
              const SizedBox(height: 20),

              // Hint text for grading / testing
              const Text(
                'Hint: Username = admin, Password = 12345',
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Home screen shown after successful login
class HomeScreen extends StatelessWidget {
  // Constructor for HomeScreen
  const HomeScreen({super.key});

  // Builds the home screen UI
  @override
  Widget build(BuildContext context) {
    // Scaffold provides basic layout for the home screen
    return Scaffold(
      // Top bar of home screen
      appBar: AppBar(
        // Title shown in the top bar
        title: const Text('Home'),

        // Removes back button so user uses logout
        automaticallyImplyLeading: false,
      ),

      // Centers the content on screen
      body: Center(
        // Column for vertical layout
        child: Column(
          // Keeps items centered and not stretched
          mainAxisSize: MainAxisSize.min,

          children: [
            // Success message text
            const Text(
              'Login Successful!',
              style: TextStyle(fontSize: 24),
            ),

            // Adds vertical space
            const SizedBox(height: 15),

            // Logout button
            ElevatedButton(
              onPressed: () {
                // Goes back to login screen
                Navigator.pop(context);
              },
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
