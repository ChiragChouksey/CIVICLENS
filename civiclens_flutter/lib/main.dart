import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'core/providers/app_providers.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/assistant/assistant_panel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: CivicLensApp()));
}

class CivicLensApp extends ConsumerStatefulWidget {
  const CivicLensApp({super.key});

  @override
  ConsumerState<CivicLensApp> createState() => _CivicLensAppState();
}

class _CivicLensAppState extends ConsumerState<CivicLensApp> {
  void _syncAuth() {
    ref.read(isAuthenticatedProvider.notifier).state =
        client.auth.isAuthenticated;
  }

  @override
  void initState() {
    super.initState();
    syncAuthState(_syncAuth);
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_syncAuth);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'CivicLens',
      debugShowCheckedModeBanner: false,
      theme: CivicTheme.light(),
      darkTheme: CivicTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
      builder: (context, child) {
        return Stack(
          children: [
            ?child,
            const AssistantLauncher(),
          ],
        );
      },
    );
  }
}
