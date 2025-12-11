import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube/provider/user_provider.dart';
import 'package:youtube/widgets/buttons.dart';
import 'package:youtube/widgets/page_tab_bar.dart';
import 'package:youtube/widgets/tab_bar_view_page.dart';
import 'package:youtube/widgets/top_header.dart';

class MyChannerScreen extends ConsumerWidget {
  const MyChannerScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(currentUserProvider)
        .when(
          data: (currentUser) => DefaultTabController(
            length: 7,
            child: Scaffold(
              body: SafeArea(
                child: Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Column(
                    children: [
                      //top header
                      TopHeader(user: currentUser),
                      Text('More about this channel'),

                      // Buttons
                      Buttons(),
                      //tab bar
                      PageTabBar(),
                      // tab bar view
                      TabBarViewPage(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          error: (error, stackTrace) => Container(color: Colors.red),
          loading: () => Center(child: CircularProgressIndicator()),
        );
  }
}
