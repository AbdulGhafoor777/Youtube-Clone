import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube/services/user_data_service.dart';
import 'package:youtube/widgets/flate_button.dart';

class UsernamePage extends ConsumerStatefulWidget {
  const UsernamePage({
    super.key,
    required this.displayName,
    required this.email,
    required this.profilePic,
  });
  final String displayName;
  final String profilePic;
  final String email;

  @override
  ConsumerState<UsernamePage> createState() => _UsernamePageState();
}

class _UsernamePageState extends ConsumerState<UsernamePage> {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final firestore = FirebaseFirestore.instance;
  bool isValidate = true;

  void validateUsername() async {
    final userTrack = await firestore.collection('users').get();

    final listOfUsers = userTrack.docs.map((user) => user).toList();
    String? targetedUsername;

    for (var user in listOfUsers) {
      if (usernameController.text == user.data()['username']) {
        targetedUsername = user.data()['username'];
        setState(() {
          isValidate = false;
        });
      }
      if (usernameController.text != targetedUsername) {
        setState(() {
          isValidate = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(
                vertical: 26,
                horizontal: 14,
              ),
              child: Text(
                'Enter the UserName',
                style: TextStyle(color: Colors.blueGrey),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 15, right: 15),
              child: Form(
                key: formKey,
                child: TextFormField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    suffixIcon: isValidate
                        ? Icon(Icons.verified_user_rounded)
                        : Icon(Icons.cancel),
                    suffixIconColor: isValidate ? Colors.green : Colors.red,
                    hintText: 'Insert Usernmae',
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.green),
                    ),
                  ),
                  onChanged: (username) {
                    validateUsername();
                  },
                  autovalidateMode: AutovalidateMode.always,
                  validator: (username) {
                    return isValidate ? null : 'username already taken';
                  },
                ),
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 45, left: 8, right: 8),
              child: FlatButton(
                color: isValidate ? Colors.green : Colors.green.shade100,
                onPressed: () async {
                  // add user's data to database
                  isValidate
                      ? await ref
                            .read(userDataServiceProvider)
                            .addUserDataToFirestore(
                              displayName: widget.displayName,
                              username: usernameController.text,
                              email: widget.email,
                              profilePic: widget.profilePic,
                              description: '',
                            )
                      : null;
                },
                text: 'Continue',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// logic No 1:
// the first logic functionality is (have the unique User's name)
// whenever the user is typing something inside this text field and they are
// entering their user name, I want to add this functionality  that it should just go
// and check the database, if the username that is typed inside this textfield is similar to
// any of the text to any of the usernames inside my data base if they are the same I want to just give 
// an error to the user to say 'the user name is already taken' so this my goal 


// typing username inside text field
// go and check the database
// if typed username is similar to the username inside the database
// give error 'the user name is already taken'

