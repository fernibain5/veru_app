import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veru/src/constants/app_strings.dart';
import 'package:veru/src/constants/app_theme.dart';
import 'package:veru/src/routing/app_router.dart';

class VeruApp extends ConsumerWidget {
  const VeruApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(goRouterProvider);
    return MaterialApp.router(
      routerConfig: goRouter,
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: veruTheme,
    );
  }
}
