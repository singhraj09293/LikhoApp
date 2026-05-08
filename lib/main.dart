import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notes_app/Models/foldermodel.dart';
import 'package:notes_app/Models/notesmodel.dart';
import 'package:notes_app/pages/folders.dart';
import 'package:notes_app/pages/home_page.dart';
import 'package:notes_app/pages/splash_screen.dart';
import 'package:notes_app/provider/folder_provider.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:notes_app/provider/theme_model.dart';
import 'package:notes_app/routes/my_routes.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NotesModelAdapter());
  await Hive.openBox<NotesModel>('notes');
  Hive.registerAdapter(FolderModelAdapter());
  await Hive.openBox<FolderModel>('folder');
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeModel()),
        ChangeNotifierProvider(create: (_) => NotesProvider()),
        ChangeNotifierProvider(create: (_)=>FolderProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeModel>();
    return MaterialApp(
      routes: {
        Myroutes.home: (context) => HomePage(),
        Myroutes.folder: (context) => Folders(),
      },
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Color(0xffF2F2F2),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xffF2F2F2)),
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xff1C1C1E),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFF1C1C1E)),
        cardColor: Color(0xff2C2C2E),
        colorScheme: ColorScheme.dark(surface: Color(0xFF2C2C2C)),
      ),
      themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
      home: SplashScreen(),
    );
  }
}
