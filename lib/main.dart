import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final rawApiServerUrl = dotenv.env['API_SERVER_URL']?.trim();
    final apiServerUrl = (rawApiServerUrl == null || rawApiServerUrl.isEmpty)
        ? 'Belum diatur'
        : rawApiServerUrl;

    return MaterialApp(
      title: 'Pertemuan 7',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF800000)),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Clean Architecture')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SelectableText(apiServerUrl, textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}
