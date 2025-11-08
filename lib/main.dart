import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_theme.dart';
import 'core/providers/auth_provider.dart';
import 'core/providers/table_provider.dart';
import 'core/providers/order_provider.dart';
import 'core/sockets/socket_service.dart';
import 'screens/common/splash_screen.dart';
import 'routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final socketService = SocketService();
  socketService.initSocket(); // initialize socket

  runApp(MultiProvider(
    providers: [
      // ChangeNotifierProvider(create: (_) => socketService),
      ChangeNotifierProvider(create: (_) => AuthProvider()),
      ChangeNotifierProvider(create: (_) => TableProvider()),
      ChangeNotifierProvider(create: (_) => OrderProvider()),
    ],
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant App',
      theme: AppTheme.light(),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      onGenerateRoute: AppRoutes.generate,
    );
  }
}
