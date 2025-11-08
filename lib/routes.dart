import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/waiter/waiter_dashboard.dart';
import 'screens/chef/chef_dashboard.dart';
import 'screens/cashier/cashier_dashboard.dart';

class AppRoutes {
  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case '/login':
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case '/register':
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case '/waiter':
        return MaterialPageRoute(builder: (_) => WaiterDashboard());
      case '/chef':
        return MaterialPageRoute(builder: (_) => ChefDashboard());
      case '/cashier':
        return MaterialPageRoute(builder: (_) => CashierDashboard());
      default:
        return MaterialPageRoute(builder: (_) => LoginScreen());
    }
  }
}
