import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veru/src/app.dart';

class AppBootstrap {
  Widget createRootWidget({required ProviderContainer container}) {
    registerErrorHandlers();
    return UncontrolledProviderScope(
      container: container,
      child: const VeruApp(),
    );
  }

  void registerErrorHandlers() {
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      debugPrint(details.toString());
    };
    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      debugPrint('$error\n$stack');
      return true;
    };
    ErrorWidget.builder = (FlutterErrorDetails details) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red,
          title: const Text('Ocurrio un error'),
        ),
        body: Center(child: Text(details.toString())),
      );
    };
  }
}
