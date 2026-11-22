import 'package:flutter/material.dart';

/// Non-web fallback for the 3D viewer.
class AnatomyHost extends StatelessWidget {
  const AnatomyHost({super.key, required this.state, this.onHotspot});
  final Map<String, Object?>? state;
  final void Function(int findingId)? onHotspot;

  @override
  Widget build(BuildContext context) => const Center(
    child: Text('The 3D viewer runs in the web app.'),
  );
}
