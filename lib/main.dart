import 'package:flutter/material.dart';
import 'package:login_register/configurations.dart';
import 'package:login_register/register_page.dart';
import 'package:login_register/utility.dart';
import 'package:login_register/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  // Load any registered users saved from previous sessions
  final savedUsers = prefs.getStringList('registered_users') ?? [];
  for (final entry in savedUsers) {
    final parts = entry.split('|');
    if (parts.length == 2) {
      final userId = parts[0];
      final password = parts[1];
      final alreadyExists = Configurations.credentials
          .any((c) => c['userid'] == userId);
      if (!alreadyExists) {
        Configurations.credentials.add({'userid': userId, 'password': password});
      }
    }
  }

  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  runApp(MyApp(initialRoute: isLoggedIn ? '/home' : '/'));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, this.initialRoute = '/'});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      initialRoute: initialRoute,
      routes: {
        '/': (context) => const MyHomePage(title: 'Login'),
        '/home': (context) => const HomePage(),
      },
    );
  }
}



class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _userID = TextEditingController();
  final _password = TextEditingController();
  
  final _userIDError = ValueNotifier<bool>(false);
  final _passwordError = ValueNotifier<bool>(false);
  final _isPasswordObscure = ValueNotifier<bool>(true);

  String? _userIDErrorText;
  String? _passwordErrorText;

  void validate() {
    setState(() {
      _userIDError.value = true;
      _userIDErrorText = _setUserIDErrorText(_userID.text);
      _passwordError.value = true;
      _passwordErrorText = _setPasswordErrorText(_password.text);
    });

    if (_userIDErrorText == null && _passwordErrorText == null) {
      if (Utility.validateCredentials(
        userId: _userID.text.trim(),
        password: _password.text.trim(),
      )) {
        SharedPreferences.getInstance().then(
          (prefs) => prefs.setBool('isLoggedIn', true),
        );
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Center(
                child: Text(
              "Invalid Credentials",
              style: TextStyle(fontSize: 20),
            )),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Center(
                child: Text(
              "Try Sign Up",
              style: TextStyle(fontSize: 20),
            )),
            backgroundColor: Colors.deepOrange,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  String? _setUserIDErrorText(String value) {
    if (value.isEmpty) return 'Please enter email ID';
    if (!Utility.validateEmail(value)) return 'Please enter valid email ID';
    return null;
  }

  String? _setPasswordErrorText(String value) {
    if (value.isEmpty) return 'Please enter Password';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: _userIDError,
                  builder: (context, errorEnabled, child) {
                    return ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _userID,
                      builder: (context, value, child) {
                        _userIDErrorText =
                            errorEnabled ? _setUserIDErrorText(value.text) : null;
                        return TextField(
                          controller: _userID,
                          onChanged: !errorEnabled
                              ? (value) {
                                  _userIDError.value = true;
                                }
                              : null,
                          decoration: InputDecoration(
                            labelText: 'User ID',
                            labelStyle:
                                const TextStyle(fontWeight: FontWeight.bold),
                            errorText: _userIDErrorText,
                            hintText: 'dhiraj.jadhav@vit.edu',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: ValueListenableBuilder<bool>(
                  valueListenable: _passwordError,
                  builder: (context, errorEnabled, child) {
                    return ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _password,
                      builder: (context, value, child) {
                        _passwordErrorText =
                            errorEnabled ? _setPasswordErrorText(value.text) : null;
                        return ValueListenableBuilder<bool>(
                          valueListenable: _isPasswordObscure,
                          builder: (context, isObscure, child) {
                            return TextField(
                              obscureText: isObscure,
                              controller: _password,
                              onChanged: !errorEnabled
                                  ? (value) {
                                      _passwordError.value = true;
                                    }
                                  : null,
                              decoration: InputDecoration(
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    _isPasswordObscure.value =
                                        !_isPasswordObscure.value;
                                  },
                                  icon: Icon(
                                    isObscure
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                ),
                                label: const Text(
                                  'Password',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                errorText: _passwordErrorText,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 200,
                child: ElevatedButton(
                    onPressed: validate, child: const Text('Login')),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 200,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RegisterPage()),
                    );
                  },
                  child: const Text('Sign Up'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _userID.dispose();
    _password.dispose();
    _userIDError.dispose();
    _passwordError.dispose();
    _isPasswordObscure.dispose();
    super.dispose();
  }
}
