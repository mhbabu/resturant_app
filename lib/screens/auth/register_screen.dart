import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool loading = false;

  void _register() async {
    // For local demo, just show a snackbar
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Registration done')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(controller: _nameCtrl, hintText: 'Name'),
              SizedBox(height: 12),
              CustomTextField(controller: _emailCtrl, hintText: 'Email'),
              SizedBox(height: 12),
              CustomTextField(
                  controller: _passCtrl,
                  hintText: 'Password',
                  obscureText: true),
              SizedBox(height: 20),
              CustomButton(
                  text: loading ? 'Loading...' : 'Register',
                  onPressed: loading ? null : _register),
            ],
          ),
        ),
      ),
    );
  }
}
