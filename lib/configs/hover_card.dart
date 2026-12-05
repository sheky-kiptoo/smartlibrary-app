import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:get/get.dart';

class HoverCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final RxBool hovering = false.obs;

  HoverCard({super.key, required this.child, this.padding = EdgeInsets.zero});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => hovering.value = true,
      onExit: (_) => hovering.value = false,
      child: Obx(
        () => AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: hovering.value ? primaryColor : lineColor,
            ),
            boxShadow: hovering.value
                ? [
                    BoxShadow(
                      color: primaryColor.withAlpha(35),
                      blurRadius: 14,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : [],
          ),
          child: child,
        ),
      ),
    );
  }
}
