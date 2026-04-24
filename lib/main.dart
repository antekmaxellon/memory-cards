import 'package:flutter/material.dart';
import 'package:memory_cards/utils/colors.dart';
import 'package:memory_cards/widgets/app_gate_keeper.dart';
import 'utils/notification_service.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.instance.init();
  await ThemePersistence.loadTheme();
  runApp(const MemoryCardsApp());
}

class MemoryCardsApp extends StatelessWidget {
  const MemoryCardsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeNotifier,
      builder: (context, value, child) {
        return MaterialApp(
          title: 'Memory Cards',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: AppTheme.lightColorScheme,
            useMaterial3: true,
            cardTheme: const CardThemeData(
              elevation: 2,
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            appBarTheme: AppBarTheme(
              centerTitle: false,
              titleTextStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 20,
                color: AppTheme.lightColorScheme.onSurface,
              ),
              surfaceTintColor: AppTheme.lightColorScheme.surface,
              elevation: 2,
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: AppTheme.darkColorScheme,
            cardTheme: CardThemeData(
              elevation: 2,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shadowColor: Color.fromRGBO(124, 72, 197, 1.0)
            ),
            appBarTheme: AppBarTheme(
              centerTitle: false,
              titleTextStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 20,
                color: AppTheme.darkColorScheme.onSurface,
              ),
              surfaceTintColor: AppTheme.darkColorScheme.surface,
              elevation: 2,
            ),
          ),
          themeMode: value,
          home: AppGatekeeper()
        );
      },
    );
  }
}

