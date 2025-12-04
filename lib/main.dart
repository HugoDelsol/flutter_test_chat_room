import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_glass_morphism/flutter_glass_morphism.dart';
import 'package:provider/provider.dart'; 
import 'package:test_flutter_android/firebase_options.dart';
import 'package:test_flutter_android/providers/server_provider.dart'; 
import 'package:test_flutter_android/screen/add/serverAdd/addServer.dart';
import 'package:test_flutter_android/screen/home/home.dart';
import 'package:test_flutter_android/connection/switchWidgets.dart';
import 'package:test_flutter_android/data/services/apiGetServer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.web,
  );

  ApiGetServer apiGetServer = ApiGetServer();
  apiGetServer.getServerByUid();

  runApp(
    ChangeNotifierProvider(
      create: (_) => ServerProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassMorphismThemeProvider(
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
          ),
        ),
        initialRoute: '/register',
        routes: {
          '/': (context) => Home(),
          '/register': (context) => SwitchWidget(),
          '/addServer': (context) => AddServer(),
        },
      ),
    );
  }
}
