import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/auth_provider.dart';
import 'register_screen.dart';
import '../waiter/waiter_dashboard.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool loading = false;

  void _login() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    setState(() => loading = true);
    final success = await auth.login(_emailCtrl.text, _passCtrl.text);
    setState(() => loading = false);

    if (success) {
      // Navigate based on role
      Widget page;
      switch (auth.user!.role) {
        case 'waiter':
          page = WaiterDashboard();
          break;
        default:
          page = WaiterDashboard(); // placeholder for other roles
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => page),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Invalid email/password')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Login', style: TextStyle(fontSize: 28)),
              SizedBox(height: 20),
              CustomTextField(controller: _emailCtrl, hintText: 'Email'),
              SizedBox(height: 12),
              CustomTextField(
                controller: _passCtrl,
                hintText: 'Password',
                obscureText: true,
              ),
              SizedBox(height: 20),
              CustomButton(
                text: loading ? 'Loading...' : 'Login',
                onPressed: loading ? null : _login,
              ),
              SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RegisterScreen()),
                  );
                },
                child: Text('Create new account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
