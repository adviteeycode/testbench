import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:testbench/provider/user_provider.dart';
import 'package:testbench/screens/login_screen.dart';
import 'package:window_manager/window_manager.dart';

/////////////////////////////////////////////////////////////////////////////
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  await windowManager.ensureInitialized();

  runApp(ChangeNotifierProvider(create: (_) => UserProvider(), child: MyApp()));

  windowManager.waitUntilReadyToShow().then((_) async {
    await windowManager.setFullScreen(true);
    await windowManager.setAlwaysOnTop(true);
    await windowManager.setPreventClose(true); // Prevent Alt+F4 directly
    await windowManager.setSkipTaskbar(true); // Hide from taskbar
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TestBench',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: LoginScreen(),
    );
  }
}
