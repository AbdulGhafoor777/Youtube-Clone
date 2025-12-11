import 'package:flutter/material.dart';
import 'package:youtube/widgets/setting_items.dart';

class ChannelSettingScreen extends StatelessWidget {
  const ChannelSettingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 0),
          child: Column(
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 170,
                    width: double.infinity,
                    child: Image.asset(
                      'assets/images/flutter_b.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    left: 190,
                    top: 65,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.grey,
                    ),
                  ),
                  Positioned(
                    right: 16,
                    top: 10,
                    child: Image.asset(
                      'assets/icons/camera.png',
                      height: 34,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              // second part
              SettingItems(
                identifier: 'Name',
                onPressed: () {},
                value: 'Abdul Ghafoor',
              ),
              SettingItems(
                identifier: 'Name',
                onPressed: () {},
                value: 'Abdul Ghafoor',
              ),
              SettingItems(
                identifier: 'Descriptions',
                onPressed: () {},
                value: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
