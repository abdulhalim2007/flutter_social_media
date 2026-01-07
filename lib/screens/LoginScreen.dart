// ignore_for_file: unused_local_variable

import 'dart:convert';

import 'package:app/HiveDb/getBox.dart';
import 'package:app/HiveDb/loggedInUserData.dart';
import 'package:app/HiveDb/userLoggedInOrNotModel.dart';
import 'package:app/state_management.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../state_management.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:http/http.dart' as http;

class Login extends StatefulWidget {
  Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  var loading = false;

  final _formKey = GlobalKey<FormState>();

  late var email;

  late var password;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Vx.black,
      body: Center(
        child: Container(
          height: 350,
          width: 400,
          decoration: BoxDecoration(
              color: Vx.gray900, borderRadius: BorderRadius.circular(15)),
          child: Column(
            children: [
              loading
                  ? LinearProgressIndicator().pLTRB(10, 0, 10, 0)
                  : Container(),
              "Login".text.bold.gray200.xl2.make().pLTRB(0, 15, 0, 0),
              Form(
                key: _formKey,
                child: Column(
                  // ignore: prefer_const_literals_to_create_immutables
                  children: [
                    // ignore: prefer_const_constructors
                    TextFormField(
                      style: TextStyle(color: Colors.grey[100]),
                      onChanged: (value) {
                        email = value;
                      },
                      validator: (value) {
                        if (value != null && value.contains('@')) {
                          return null;
                        } else {
                          return "Enter a valid email";
                        }
                      },
                      decoration: InputDecoration(
                        hintText: "Enter your email",
                        hintStyle: TextStyle(color: Colors.grey[100]),
                        // focusedBorder: OutlineInputBorder(
                        //     borderSide: BorderSide(color: Vx.gray100),
                        //     borderRadius: BorderRadius.circular((15))),
                        // border: OutlineInputBorder(
                        //     borderSide:
                        //         BorderSide(color: Vx.gray100, width: 1000),
                        //     borderRadius: BorderRadius.circular((10)))
                      ),
                    ).px12(),
                    Padding(padding: EdgeInsets.only(bottom: 10)),
                    TextFormField(
                      onChanged: (value) {
                        password = value;
                      },
                      validator: (value) {
                        if (value != null && value.length > 3) {
                          return null;
                        } else {
                          return "Password must be more than 3 characters";
                        }
                      },
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Enter your password",
                        hintStyle: TextStyle(color: Colors.grey[100]),
                        // focusedBorder: OutlineInputBorder(
                        //     borderSide: BorderSide(color: Vx.gray100),
                        //     borderRadius: BorderRadius.circular((15))),
                        // border: OutlineInputBorder(
                        //     borderSide: BorderSide(color: Vx.gray100),
                        //     borderRadius: BorderRadius.circular((10)))
                      ),
                    ).px12(),
                    Padding(padding: EdgeInsets.only(bottom: 10)),
                    ElevatedButton(
                      onPressed: () async {
                        setState(() {
                          loading = true;
                        });
                        print(loading);
                        _formKey.currentState?.validate();
                        var res = await http.post(
                            Uri.parse(
                                'https://backend-5akk.onrender.com/auth/login'),
                            // headers: {'Content-Type': 'application/json'},
                            encoding: Encoding.getByName('utf-8'),
                            body: {'email': email, 'password': password});
                        print(res);
                        setState(() {
                          loading = false;
                        });
                        var resp = json.decode(res.body);
                        print(resp);
                        if (resp['err'] == null && resp['msg'] == null) {
                          var box = await getBox();
                          var yesorno = UserLoggedInOrNot()
                            ..loggedInOrNot = true;
                          await box.put('yesorno', yesorno);
                          print(box.get('yesorno')?.loggedInOrNot);
                          var userDataBox = await getUserData();
                          print(resp);
                          var userDataMap = LoggedInUserData()
                            ..userId = resp['_id']
                            ..username = resp['username']
                            ..fullName = resp['fullName']
                            ..email = resp['email']
                            ..profilePicture = resp['profilePicture']
                            ..coverPicture = resp['coverPicture']
                            ..followers = resp['followers']
                            ..following = resp['following'];
                          await userDataBox.put('userData', userDataMap);
                          print(userDataBox.get('userData')?.email);
                          // setPrefData(resp['_id']);
                          // print(getPrefData());
                          print('hey there');
                          // final data = LoggedInOrNot(true);
                          // await MongoDatabase.insert(data);
                          // print(MongoDatabase.find());
                          // final pref = await SharedPreferences.getInstance();
                          // await pref.setString(
                          //     'user', jsonEncode(resp).toString());
                          // var data = await pref.getString('user');

                          Navigator.of(context).pushReplacementNamed('/');
                          final snackBar = SnackBar(
                            content: Text("Logged in successfully!"),
                            action: SnackBarAction(
                              label: 'Close',
                              onPressed: () {
                                // Some code to undo the change.
                              },
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        } else {
                          final snackBar = SnackBar(
                            content: Text(resp['msg'].toString()),
                            action: SnackBarAction(
                              label: 'Close',
                              onPressed: () {
                                // Some code to undo the change.
                              },
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        }
                      },
                      child: "Login".text.lg.make().p(10),
                    ),
                    InkWell(
                      onTap: () =>
                          Navigator.pushReplacementNamed(context, '/register'),
                      child: "Don't have an account. Register here"
                          .text
                          .gray500
                          .make(),
                    ).p12(),
                  ],
                ).p16(),
              )
            ],
          ),
        ).pLTRB(32, 0, 32, 0),
      ),
    );
  }
}
