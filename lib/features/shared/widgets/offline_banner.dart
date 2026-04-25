import 'package:flutter/material.dart';

class OfflineBanner extends StatelessWidget {
  final bool isOffline;

  const OfflineBanner({super.key, required this.isOffline});

  @override
  Widget build(BuildContext context) {
    if (!isOffline) return const SizedBox();

    return Container(
      width: double.infinity,
      color: Colors.amber,
      padding: const EdgeInsets.all(8),
      child: const Text(
        "Offline — showing cached data",
        textAlign: TextAlign.center,
      ),
    );
  }
}