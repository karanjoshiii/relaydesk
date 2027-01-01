// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

import 'client.dart';
import 'screens/auth_screen.dart';
import 'screens/desk_shell.dart';
import 'theme/relaydesk_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const RelaydeskApp());
}

class RelaydeskApp extends StatefulWidget {
  const RelaydeskApp({super.key});

  @override
  State<RelaydeskApp> createState() => _RelaydeskAppState();
}

class _RelaydeskAppState extends State<RelaydeskApp> {
  ThemeMode _themeMode = ThemeMode.light;
  AuthResponse? _auth;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  Future<void> _signOut() async {
    final token = _auth?.token;
    setState(() => _auth = null);
    if (token != null) {
      await client.auth.signOut(token).catchError((_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RelayDesk — Customer Support & SLA Triage',
      debugShowCheckedModeBanner: false,
      theme: RelaydeskTheme.light(),
      darkTheme: RelaydeskTheme.dark(),
      themeMode: _themeMode,
      home: _auth == null
          ? AuthScreen(
              onAuthenticated: (auth) => setState(() => _auth = auth),
            )
          : DeskShell(
              auth: _auth!,
              onSignOut: _signOut,
              isDark: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
            ),
    );
  }
}
