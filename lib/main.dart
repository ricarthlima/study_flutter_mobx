import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '_core/injection/injection_container.dart';
import 'features/settings/domain/theme_store.dart';
import 'features/todolist/domain/stores/todo_list_store.dart';
import 'features/todolist/presentation/todo_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp, // Retrato para cima
    DeviceOrientation.portraitDown, // Retrato de cabeça para baixo
  ]);

  setupGetIt();
  await getIt<TodoListStore>().onLoad();
  await getIt<ThemeStore>().onLoad();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => MaterialApp(
        title: "Uma simples lista",
        home: TodoScreen(),
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: getIt<ThemeStore>().themeMode,
        supportedLocales: [
          Locale('pt', 'BR'), // Adiciona suporte ao português do Brasil
        ],
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate, // Suporte para iOS também
        ],
      ),
    );
  }
}
