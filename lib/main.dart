import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:vulnerability_scanner/views/home_page.dart';
import 'viewmodels/scan_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const supabaseUrl = 'https://acfwzicvervpfbdizxbb.supabase.co';
  const supabaseKey = 'sb_publishable_anYMuWbwU5XbPzYxfaelBg_REKOmWsv';

  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ScanViewModel(),
      child: MaterialApp(
        title: '',
        theme: ThemeData(primarySwatch: Colors.blue),
        debugShowCheckedModeBanner: false,
        home: const HomePage(),
      ),
    );
  }
}
