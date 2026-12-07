import 'package:flutter/widgets.dart';

/// Runs [onDispose] when this widget leaves the tree.
///
/// Wrap a dialog built inside a plain function with it, and dispose the
/// dialog's controllers and focus nodes there. A dialog is removed only
/// after its closing animation, and its text fields keep using their
/// controllers until then. Disposing right after `Navigator.pop` or after
/// `showDialog` returns throws "A TextEditingController was used after
/// being disposed", which takes the screen down with it.
class DisposeWith extends StatefulWidget {
  const DisposeWith({super.key, required this.onDispose, required this.child});

  final VoidCallback onDispose;
  final Widget child;

  @override
  State<DisposeWith> createState() => _DisposeWithState();
}

class _DisposeWithState extends State<DisposeWith> {
  @override
  void dispose() {
    widget.onDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
