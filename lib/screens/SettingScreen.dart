// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'dart:convert';

import 'package:app/Components/Header.dart';
import 'package:app/HiveDb/getBox.dart';
import 'package:app/HiveDb/getCurrentUser.dart';
import 'package:app/HiveDb/loggedInUserData.dart';
import 'package:app/HiveDb/userLoggedInOrNotModel.dart';
import 'package:app/main.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:http/http.dart' as http;
import 'package:app/main.dart';

// dynamic userDataBox;
dynamic userBox2;
void main() async {
  userBox2 = await getUserData();
  print(userBox2.get('email'));
  print(
      'jkfjdslkfjksdfsdfjlksdjflkjdskfjsdkfjksldjfklsjdfkljsdkfjfkdfjcd;lksodfjsljsldjflkjdlfmsdkfjskl;dfj;sdjflsdkjflksdjfj');
}

class SettingScreen extends StatefulWidget {
  final data2;
  const SettingScreen({Key? key, this.data2}) : super(key: key);
  @override
  State<SettingScreen> createState() => _SettingScreenState(data2: data2);
}

class _SettingScreenState extends State<SettingScreen> {
  dynamic data2;
  _SettingScreenState({this.data2});

  @override
  void initState() {
    // Future.delayed(Duration.zero, setData);
    super.initState();
    void somefunc() async {
      userBox2 = await getUserData();
      print(userBox2.get('userData')?.email);
      print(
          'jkfjdslkfjksdfsdfjlksdjflkjdskfjsdkfjksldjfklsjdfkljsdkfjfkdfjcd;lksodfjsljsldjflkjdlfmsdkfjskl;dfj;sdjflsdkjflksdjfj');
      this.setState(() {});
    }

    somefunc();
    // var currentUser =setData();
    // userData = setData();
    // print(
    //     'jkfjdslkfjksdfsdfjlksdjflkjdskfjsdkfjksldjfklsjdfkljsdkfjfkdfjcd;lksodfjsljsldjflkjdlfmsdkfjskl;dfj;sdjflsdkjflksdjfj');
  }

  // dynamic setData() async {
  //   var currentUserBox = await getUserData();
  //   print(currentUserBox.get('userData')?.email);
  //   print(
  //       'jkfjdslkfjksdfsdfjlksdjflkjdskfjsdkfjksldjfklsjdfkljsdkfjfkdfjcd;lksodfjsljsldjflkjdlfmsdkfjskl;dfj;sdjflsdkjflksdjfj');
  //   return currentUserBox;
  // }

  Future<void> _showAlertDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Vx.gray900,
          // <-- SEE HERE
          title: const Text(
            'Wanna logout?',
            style: TextStyle(color: Colors.white),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: const <Widget>[
                Text(
                  'Are you sure want to logout?',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text(
                'No',
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text(
                'Yes',
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () async {
                print('Yah did you see it');
                var loggedBox = await getBox();
                print(loggedBox.get('yesorno')?.loggedInOrNot);
                var yesorno = UserLoggedInOrNot()..loggedInOrNot = false;
                await loggedBox.put('yesorno', yesorno);
                print(loggedBox.get('yesorno')?.loggedInOrNot);
                Navigator.pushReplacementNamed(context, '/login');
                final snackBar = SnackBar(
                  content: Text("Logged out successfully!"),
                  action: SnackBarAction(
                    label: 'Close',
                    onPressed: () {
                      // Some code to undo the change.
                    },
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Header(),
          Padding(padding: EdgeInsets.fromLTRB(0, 0, 0, 30)),
          mounted
              ? Column(
                  children: [
                    userBox2 != null
                        ? Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: NetworkImage(
                                    'https://backend-5akk.onrender.com/images/${userBox2?.get('userData')?.profilePicture}',
                                  )),
                            ),
                          )
                        : Text("Loading"),
                    Padding(padding: EdgeInsets.fromLTRB(0, 0, 0, 20)),
                    Container(
                        decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(10)),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                          ),
                          child: Column(
                            children: [
                              Padding(
                                  padding: EdgeInsets.fromLTRB(0, 20, 0, 0)),
                              Text(
                                "${userBox2?.get('userData')?.fullName}",
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Vx.gray100),
                              ),
                              Padding(
                                  padding: EdgeInsets.fromLTRB(0, 0, 0, 10)),
                              Text(
                                '@${userBox2?.get('userData')?.username}',
                                style: TextStyle(
                                    fontSize: 17, color: Colors.grey[500]),
                              ),
                              Padding(
                                  padding: EdgeInsets.fromLTRB(0, 0, 0, 20)),
                              Text(
                                'Logged in as ${userBox2?.get('userData')?.email}',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.grey[500]),
                              ),
                              Padding(
                                  padding: EdgeInsets.fromLTRB(0, 0, 0, 40)),
                              ElevatedButton(
                                  onPressed: _showAlertDialog,
                                  child: Text(
                                    'Logout',
                                    style: TextStyle(fontSize: 17),
                                  ))
                            ],
                          ),
                        ).p(20))
                  ],
                )
              : CircularProgressIndicator(
                  strokeWidth: 5,
                )
        ],
      ).py(40).px(10),
    );
  }
}
