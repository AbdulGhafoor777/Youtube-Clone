import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube/model/user_model.dart';

final userDataServiceProvider = Provider(
  (ref) => UserDataService(
    auth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  ),
);

class UserDataService {
  UserDataService({required this.auth, required this.firestore});
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  Future<void> addUserDataToFirestore({
    required String displayName,
    required String username,
    required String email,
    required String profilePic,
    required String description,
  }) async {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception("User is not logged in, cannot save data.");
    } else {
      print("Saving user: ${user.uid}");
    }

    UserModel userModel = UserModel(
      displayName: displayName,
      username: username,
      email: email,
      profilePic: profilePic,
      userId: user.uid,
      subscriptions: [],
      videos: 0,
      description: description,
      type: 'user',
    );
    print("User saved to Firestore");
    await firestore
        .collection('users')
        .doc(auth.currentUser!.uid)
        .set(userModel.toJson());
  }

  Future<UserModel> fetchCurrentUserData() async {
    final currentUserMap = await firestore
        .collection('users')
        .doc(auth.currentUser!.uid)
        .get();

    UserModel userModel = UserModel.fromJson(currentUserMap.data()!);
    return userModel;
  }
}
