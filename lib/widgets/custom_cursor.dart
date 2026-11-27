import 'package:flutter/material.dart';

/// A simple wrapper that ensures the mouse cursor becomes a 'Hand' (Click)
/// when hovering over interactive elements.
/// This replaces the complex CustomCursorOverlay for a smoother, native experience.
class GameInteractable extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const GameInteractable({
    Key? key, 
    required this.child, 
    this.onTap
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click, // Native Hand Cursor
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: child,
      ),
    );
  }
}
