import 'package:flutter/material.dart';

class TabBarViewPage extends StatelessWidget {
  const TabBarViewPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
        children: [
          Center(child: Text('Home')),
          Center(child: Text('Videos')),
          Center(child: Text('Shorts')),
          Center(child: Text('Comunity')),
          Center(child: Text('playlists')),
          Center(child: Text('channel')),
          Center(child: Text('about')),
        ],
      ),
    );
  }
}
