import 'package:flutter/material.dart';
import 'package:person_finances/core/config/setup_locator.dart';
import 'package:person_finances/core/routes/routes.dart';
import 'package:person_finances/app/utils/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://ztbvlppaazgwccmpeoln.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inp0YnZscHBhYXpnd2NjbXBlb2xuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI1MzgwMzcsImV4cCI6MjA3ODExNDAzN30.Hg2hp9l83WE4UmbR51XdmVOBmlUIvnDWOeV4UNDkmBM',
  );

  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Fintrack',
      routerConfig: router,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
    );
  }
}
