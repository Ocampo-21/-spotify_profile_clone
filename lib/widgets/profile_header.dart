import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      children: [
        Container(
          height: 220,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF535353), Color(0xFF121212)],
            ),
          ),
        ),
        Positioned(
          left: Space.md,
          right: Space.md,
          bottom: Space.md,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 44,
                backgroundColor: Color(0xFF1DB954),
                child: Icon(Icons.person, size: 48, color: Colors.white),
              ),
              const SizedBox(height: Space.sm),
              Text('Andrea Ocampo', style: theme.textTheme.headlineMedium),
            ],
          ),
        ),
      ],
    );
  }
}
