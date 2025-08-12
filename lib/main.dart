import 'package:bank_pos/viewmodels/login_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bank_pos/provider/auth_provider.dart';
import 'package:bank_pos/service/connectivity_manager.dart';
import 'features/splash_screen/splash_screen.dart';
import 'utils/theme/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ConnectivityManager().initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: POSAppTheme.lightTheme,
      home: SplashScreen(),
    );
  }
}
