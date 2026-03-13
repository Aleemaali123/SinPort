import 'package:flutter/material.dart';
import 'package:sinport_flutter_project/presentation/screens/app_shell.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const SinportApp());
}

class SinportApp extends StatelessWidget {
  const SinportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sinport',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const AppShell(),
    );
  }
}
