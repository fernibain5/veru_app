import 'package:flutter/material.dart';
import 'package:veru/src/constants/app_colors.dart';
import 'package:veru/src/constants/app_sizes.dart';

/// Scaffold with the padding every Veru screen shares
/// (24 px sides, ~56 px top, 32 px bottom — see `docs/DESIGN.md`).
class ScreenScaffold extends StatelessWidget {
  const ScreenScaffold({
    super.key,
    required this.child,
    this.backgroundColor,
    this.scrollable = false,
    this.bottom,
  });

  final Widget child;
  final Color? backgroundColor;

  /// Wrap [child] in a scroll view. Use on form screens.
  final bool scrollable;

  /// Pinned below the scrolling content (primary action).
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    const padding = EdgeInsets.fromLTRB(
      Sizes.screenPadding,
      Sizes.screenTopPadding,
      Sizes.screenPadding,
      Sizes.screenBottomPadding,
    );

    Widget content = scrollable
        ? SingleChildScrollView(padding: padding, child: child)
        : Padding(padding: padding, child: child);

    if (bottom != null) {
      content = Column(
        children: [
          Expanded(child: content),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              Sizes.screenPadding,
              0,
              Sizes.screenPadding,
              Sizes.screenBottomPadding,
            ),
            child: bottom,
          ),
        ],
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor ?? AppColor.background,
      body: SafeArea(bottom: false, child: content),
    );
  }
}
