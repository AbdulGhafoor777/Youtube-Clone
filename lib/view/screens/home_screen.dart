import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube/provider/user_provider.dart';
import 'package:youtube/widgets/image_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                Image.asset('assets/images/youtube.jpg', height: 36),
                const SizedBox(width: 4),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: SizedBox(
                    height: 42,
                    child: ImageButton(
                      onPressed: () {},
                      image: 'cast.png',
                      haveColor: false,
                    ),
                  ),
                ),
                SizedBox(
                  height: 38,
                  child: ImageButton(
                    onPressed: () {},
                    image: 'notification.png',
                    haveColor: false,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 12, right: 15),
                  child: SizedBox(
                    height: 41.5,
                    child: ImageButton(
                      onPressed: () {},
                      image: 'search.png',
                      haveColor: false,
                    ),
                  ),
                ),
                Consumer(
                  builder: (context, ref, child) {
                    return ref
                        .watch(currentUserProvider)
                        .when(
                          data: (currentUser) => Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.grey,
                              backgroundImage: NetworkImage(
                                currentUser.profilePic,
                              ),
                            ),
                          ),
                          error: (error, stackTrace) =>
                              Container(color: Colors.red),
                          loading: () => CircularProgressIndicator(),
                        );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// next I want to display my profile picture inside the circle avatar
// so whenever the use signin they will see home for the firstime 
// they should see their profile picture which is going to be the current
// user profile picture in circle avatar so let's work on it
// for doing it we need to create consumer widget so up to now 
//
