import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// One shared app bar for inner screens: same height, same title style,
/// same back arrow everywhere.
PreferredSizeWidget appTopBar(
  BuildContext context,
  String title, {
  List<Widget>? actions,
}) {
  final width = MediaQuery.of(context).size.width.clamp(0.0, 430.0);
  final s = width / 215;
  return AppBar(
    toolbarHeight: 44 * s,
    automaticallyImplyLeading: false,
    titleSpacing: 0,
    leading: IconButton(
      icon: Icon(Icons.chevron_left, size: 22 * s),
      onPressed: () => context.pop(),
    ),
    title: Text(
      title,
      style: TextStyle(fontSize: 12 * s, fontWeight: FontWeight.bold),
    ),
    actions: actions,
  );
}
