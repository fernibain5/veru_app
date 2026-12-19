import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AsyncValueWidget<T> extends StatelessWidget {
  const AsyncValueWidget({
    super.key,
    required this.value,
    required this.data,
    this.errorWidget,
    this.loadingWidget,
  });

  final AsyncValue<T> value;
  final Widget Function(T) data;
  final Widget? errorWidget;
  final Widget? loadingWidget;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: data,
      error: (e, st) => errorWidget ?? const SizedBox.shrink(),
      loading: () =>
          loadingWidget ?? const Center(child: CircularProgressIndicator()),
    );
  }
}
