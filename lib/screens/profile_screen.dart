import 'package:flutter/material.dart';
import '../widgets/profile_header.dart';
import '../widgets/stats_row.dart';
import '../widgets/playlist_tile.dart';
import '../widgets/action_buttons_row.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const List<Map<String, dynamic>> _playlists = [
    {
      'title': 'Mis favoritas',
      'subtitle': 'Playlist · 42 canciones',
      'color': Color(0xFF1DB954),
    },
    {
      'title': 'Para estudiar',
      'subtitle': 'Playlist · 18 canciones',
      'color': Color(0xFF5F27CD),
    },
    {
      'title': 'Rock clásico',
      'subtitle': 'Playlist · 63 canciones',
      'color': Color(0xFFE84118),
    },
    {
      'title': 'Chill',
      'subtitle': 'Playlist · 27 canciones',
      'color': Color(0xFF0097E6),
    },
    {
      'title': 'Salsa y más',
      'subtitle': 'Playlist · 35 canciones',
      'color': Color(0xFFFBC531),
    },
    {
      'title': 'Descubrimiento semanal',
      'subtitle': 'Playlist · 30 canciones',
      'color': Color(0xFF8C7AE6),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        // +2: header y stats van como items extra al inicio
        itemCount: _playlists.length + 2,
        itemBuilder: (context, index) {
          if (index == 0) return const ProfileHeader();
          if (index == 1) {
            return const Column(children: [StatsRow(), ActionButtonsRow()]);
          }

          final playlist = _playlists[index - 2];
          return PlaylistTile(
            title: playlist['title'] as String,
            subtitle: playlist['subtitle'] as String,
            color: playlist['color'] as Color,
          );
        },
      ),
    );
  }
}
