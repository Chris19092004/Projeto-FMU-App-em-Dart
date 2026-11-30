import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:projeto/screens/home_shell.dart';
import 'package:projeto/screens/login_screen.dart';
import 'package:projeto/state/app_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final state = AppState();
  await state.init(); // opens the database and restores the saved login
  runApp(DevSchoolApp(state: state));
}

class DevSchoolApp extends StatelessWidget {
  const DevSchoolApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      notifier: state,
      child: MaterialApp(
        title: 'DevSchool',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF04AA6D)),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF282A35),
            foregroundColor: Colors.white,
          ),
        ),
        home: const AuthGate(),
      ),
    );
  }
}

/// Shows the login screen or the app, depending on the current session.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return app.user == null ? const LoginScreen() : const HomeShell();
  }
}
