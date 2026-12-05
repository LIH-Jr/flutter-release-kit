import 'package:flutter/material.dart';

import 'release_info.dart';

/// One screen that proves which pipeline built this app.
class ReleaseScreen extends StatefulWidget {
  const ReleaseScreen({super.key, this.loader = ReleaseInfo.load});

  final Future<ReleaseInfo> Function() loader;

  @override
  State<ReleaseScreen> createState() => _ReleaseScreenState();
}

class _ReleaseScreenState extends State<ReleaseScreen> {
  late final _info = widget.loader(); // load once, not on every rebuild

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: FutureBuilder<ReleaseInfo>(
            future: _info,
            builder: (context, snap) {
              final info = snap.data;
              if (info == null) {
                return const Center(child: CircularProgressIndicator());
              }
              return _Details(info: info);
            },
          ),
        ),
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.info});

  final ReleaseInfo info;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Chip(label: Text(info.env.toUpperCase())),
        const SizedBox(height: 16),
        Text(
          'Shipped by the pipeline.',
          style: text.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Text(
          info.label,
          key: const Key('release-label'),
          style: text.titleMedium,
        ),
      ],
    );
  }
}
