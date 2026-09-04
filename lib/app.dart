import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';

import 'shared/providers/app_provider.dart';
import 'shared/providers/task_provider.dart';
import 'shared/providers/theme_provider.dart';
import 'shared/providers/user_provider.dart';
import 'shared/providers/asia_provider.dart';
import 'shared/providers/health_provider.dart';
import 'shared/providers/auth_provider.dart';
import 'shared/providers/focus_provider.dart';

import 'features/main/main_screen.dart';
import 'features/auth/login_screen.dart';

class BuildMeApp extends StatelessWidget {
  const BuildMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => AppProvider(),
        ),

        ChangeNotifierProxyProvider2<AuthProvider, UserProvider, TaskProvider>(
          create: (_) => TaskProvider()..loadTasks(),
          update: (_, auth, user, task) {
            task?.updateProviders(user);
            if (auth.isAuthenticated) {
              task?.syncFromCloud();
            }
            return task!;
          },
        ),

        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => UserProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => AsiaProvider(),
        ),

        ChangeNotifierProxyProvider<AuthProvider, HealthProvider>(
          create: (_) => HealthProvider(),
          update: (_, auth, health) {
            if (auth.isAuthenticated) {
              health?.syncFromCloud();
            }
            return health!;
          },
        ),

        ChangeNotifierProvider(
          create: (_) => FocusProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'BuildMe',
        debugShowCheckedModeBanner: false,

        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,

        home: Consumer<AuthProvider>(
          builder: (context, auth, child) {
            return auth.isAuthenticated ? const MainScreen() : const LoginScreen();
          },
        ),

        onGenerateRoute: AppRoutes.generateRoute,
      ),
    );
  }
}