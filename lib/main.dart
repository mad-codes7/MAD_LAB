import 'package:flutter/material.dart';
import 'package:login_register/content.dart';
import 'package:login_register/register_page.dart';
import 'package:login_register/utility.dart';
import 'package:login_register/product_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Login'),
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
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Center(child: Text("SUCCESS")),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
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
              const SizedBox(height: 10),
              SizedBox(
                width: 200,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProductView()),
                      );
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_bag),
                        SizedBox(width: 8),
                        Text("Products Section"),
                      ],
                    )),
              ),
              const SizedBox(height: 10),
              TextButton(
                  onPressed: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return Content();
                    }));
                  },
                  child: const Text("View Content"))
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
