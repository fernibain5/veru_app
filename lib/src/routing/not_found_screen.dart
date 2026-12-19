import 'package:flutter/material.dart';
import 'package:veru/src/common_widgets/empty_placeholder_widget.dart';
import 'package:veru/src/common_widgets/screen_scaffold.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ScreenScaffold(
      child: EmptyPlaceholderWidget(message: 'Esta pantalla no existe'),
    );
  }
}
