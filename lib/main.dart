import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/local_auth_repository.dart';
import 'features/auth/presentation/auth_controller.dart';
import 'features/auth/presentation/login_signup_page.dart';
import 'features/shell/presentation/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final authBox = await Hive.openBox<dynamic>(LocalAuthRepository.boxName);
  await Hive.openBox<dynamic>('settings');

  runApp(
    ProviderScope(
      overrides: [
        authBoxProvider.overrideWithValue(authBox),
      ],
      child: const MuseConnectApp(),
    ),
  );
}

class MuseConnectApp extends ConsumerWidget {
  const MuseConnectApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: authState.user == null
          ? const LoginSignupPage()
          : const AppShell(),
    );
  }
}
