import 'package:flutter/material.dart';
import 'package:login_register/configurations.dart';
import 'package:login_register/utility.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<StatefulWidget> createState() => RegisterPageState();
}

class RegisterPageState extends State<RegisterPage> {
  final _userIDController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _userIDError;
  String? _passwordError;
  String? _confirmPasswordError;

  void validate() {
    setState(() {
      _userIDError = null;
      _passwordError = null;
      _confirmPasswordError = null;

      if (_userIDController.text.isEmpty) {
        _userIDError = "User ID cannot be empty";
      } else if (!Utility.validateEmail(_userIDController.text)) {
        _userIDError = "Enter a valid email";
      } else if (Utility.validateCredentials(userId: _userIDController.text)) {
        _userIDError = "User ID already exists";
      }

      if (_passwordController.text.isEmpty) {
        _passwordError = "Password cannot be empty";
      } else if (_passwordController.text.length < 6) {
        _passwordError = "Password too short";
      }

      if (_confirmPasswordController.text != _passwordController.text) {
        _confirmPasswordError = "Passwords do not match";
      }

      if (_userIDError == null &&
          _passwordError == null &&
          _confirmPasswordError == null) {
        Configurations.credentials.add({
          'userid': _userIDController.text,
          'password': _passwordController.text
        });
        // Persist to SharedPreferences
        SharedPreferences.getInstance().then((prefs) {
          final saved = prefs.getStringList('registered_users') ?? [];
          saved.add('${_userIDController.text}|${_passwordController.text}');
          prefs.setStringList('registered_users', saved);
        });
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Registration Successful")),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Register'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _userIDController,
                decoration: InputDecoration(
                  suffixIcon: TextButton(
                    onPressed: () {
                      setState(() {
                        if (Utility.validateCredentials(
                            userId: _userIDController.text)) {
                          _userIDError = "Already exists";
                        } else {
                          _userIDError = null;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("User ID available")),
                          );
                        }
                      });
                    },
                    child: const Text('Check'),
                  ),
                  labelText: 'User ID',
                  errorText: _userIDError,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  errorText: _passwordError,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _confirmPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  errorText: _confirmPasswordError,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: validate, child: const Text('Register'))
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _userIDController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
