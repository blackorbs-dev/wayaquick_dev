import 'package:flutter/material.dart';

void showFundBtmsheet({required BuildContext context, required Widget widget}) {
  showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (builder) {
        return IntrinsicHeight(child: widget);
      });
}


void showModalSheet({required BuildContext context, required Widget widget}) {
  showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (builder) {
        return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.9, // Initial height (40% of screen)
            minChildSize: 0.5, // Minimum height
            maxChildSize: 0.9, // Maximum height when keyboard is open
            builder: (context, scrollController) {
              return widget;
            });
      });
}
