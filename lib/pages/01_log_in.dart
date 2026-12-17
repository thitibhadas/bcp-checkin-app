import 'package:flutter/material.dart';
import 'package:bcp_app/pages/02_status_page.dart';
import 'package:bcp_app/pages/02_03_need_help_page.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formkey = GlobalKey<FormState>();
  String? _email;
  bool _showPassword = false;

  // Declare TextEditingControllers
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    // Initialize TextEditingControllers when the State is created
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    // Dispose Controllers to release memory when the State is removed
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // This is the correct definition for the email validator function
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'E-mail must not be empty.';
    }
    return null;
  }

  // Add a separate validator for the password field
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password must not be empty.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    // Consistent padding for form fields
    const EdgeInsets formFieldPadding = EdgeInsets.all(8.0);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('BCP Demo Log-in Page'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushNamed(context, '/0');
            },
          ),
        ],
      ),
      body: Form(
        key: _formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: formFieldPadding,
              child: TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress, // Suggest email keyboard
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  icon: Icon(Icons.person),
                  hintText: 'e.g. somchai.j@example.com',
                  labelText: 'E-mail*',
                ),
                onSaved: (String? newValue) {
                  _email = newValue;
                },
                validator: _validateEmail, // Use the correct validator function
              ),
            ),
            Padding(
              padding: formFieldPadding,
              child: TextFormField(
                controller: _passwordController, // Use the password controller
                obscureText: !_showPassword,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  icon: const Icon(Icons.security),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      setState(() {
                        _showPassword = !_showPassword;
                      });
                    },
                    child: Icon(
                      _showPassword ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                  hintText: 'Enter your password',
                  labelText: 'Password',
                ),
                validator: _validatePassword, // Use the new password validator
              ),
            ),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  if (_formkey.currentState!.validate()) {
                    _formkey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Logging in with Email: $_email'),
                      ),
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const StatusPage()),
                    );
                  }
                },
                child: const Text('Log in'),
              ),
            ),
            Text('Email saved: ${_email ?? '-'}'),
          ],
        ),
      ),
    );
  }
}