import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('asset/images/aot.png', width: 300),
          const SizedBox(height: 10),
          const Text('80%'),
          const SizedBox(height: 10),
          const Text('W Sanjay'),
        ],
      ),
    );
  }
}