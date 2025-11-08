import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/auth_provider.dart';
import '../auth/login_screen.dart';
import '../waiter/waiter_dashboard.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  void _checkLogin() async {
    await Future.delayed(Duration(seconds: 2)); // simulate splash delay
    final auth = Provider.of<AuthProvider>(context, listen: false);
    if (auth.isLoggedIn) {
      _navigateToDashboard(auth.user!.role);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    }
  }

  void _navigateToDashboard(String role) {
    Widget page;
    switch (role) {
      case 'waiter':
        page = WaiterDashboard();
        break;
      case 'chef':
        // TODO: replace with ChefDashboard()
        page = WaiterDashboard();
        break;
      case 'cashier':
        // TODO: replace with CashierDashboard()
        page = WaiterDashboard();
        break;
      default:
        page = LoginScreen();
    }

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Restaurant App',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
