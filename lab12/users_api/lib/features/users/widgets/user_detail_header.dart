import 'package:flutter/material.dart';

class UserDetailHeader extends StatelessWidget {
  const UserDetailHeader({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(radius: 35, child: Icon(Icons.person, size: 40)),
        const SizedBox(height: 20),
        Text(
          name,
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
