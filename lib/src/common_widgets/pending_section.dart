import 'package:flutter/material.dart';
import 'package:veru/src/constants/app_colors.dart';
import 'package:veru/src/constants/app_sizes.dart';

/// Scaffolding only: marks a screen whose real content is still to be built
/// from `docs/design/source/*.dc.html`.
///
/// TODO(scaffold): delete this widget once every screen is implemented.
class PendingSection extends StatelessWidget {
  const PendingSection({super.key, required this.note});

  /// What still has to be built here.
  final String note;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(Sizes.p14),
      decoration: BoxDecoration(
        color: AppColor.warningBg,
        border: Border.all(color: AppColor.warningBorder),
        borderRadius: BorderRadius.circular(Sizes.radiusInput),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pendiente',
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: AppColor.warning),
          ),
          gapH4,
          Text(
            note,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColor.warningText),
          ),
        ],
      ),
    );
  }
}
