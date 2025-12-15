import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'screens/home_screen_new.dart';
import 'models/bucket_item_model.dart';
import 'models/sub_task_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register Adapters
  Hive.registerAdapter(BucketStatusAdapter());
  Hive.registerAdapter(BucketCategoryAdapter());
  Hive.registerAdapter(SubTaskModelAdapter());
  Hive.registerAdapter(BucketItemModelAdapter());

  // Open box
  await Hive.openBox<BucketItemModel>('bucket_items');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bucket List Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5C6BC0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFF2C3E50)),
          bodyMedium: TextStyle(color: Color(0xFF2C3E50)),
          bodySmall: TextStyle(color: Color(0xFF7F8C8D)),
        ),
      ),
      themeMode: ThemeMode.light,
      home: const HomeScreenNew(),
    );
  }
}
