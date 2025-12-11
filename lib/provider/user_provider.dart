import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube/model/user_model.dart';
import 'package:youtube/services/user_data_service.dart';

final currentUserProvider = FutureProvider<UserModel>((ref) async {
  final UserModel user = await ref
      .watch(userDataServiceProvider)
      .fetchCurrentUserData();
  return user;
});
