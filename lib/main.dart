// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors
import 'dart:async';
import 'dart:convert';

import 'package:app/HiveDb/getBox.dart';
import 'package:app/HiveDb/loggedInUserData.dart';
import 'package:app/HiveDb/userLoggedInOrNotModel.dart';
import 'package:app/screens/App.dart';
import 'package:app/screens/CreatePost.dart';
import 'package:app/screens/HomeScreen.dart';
import 'package:app/screens/LoginScreen.dart';
import 'package:app/screens/ProfileScreen.dart';
import 'package:app/screens/RegisterScreen.dart';
import 'package:app/screens/SearchScreen.dart';
import 'package:app/screens/messagescreen.dart';
import 'package:app/screens/splash.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter/services.dart';

import 'package:http/http.dart' as http;

var data;
dynamic box;
var check;
// var userBox3 = getUserData();
dynamic userBox3;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await MongoDatabase.connect();
  // data = await MongoDatabase.find();
  // print(data);
  await Hive.initFlutter();
  Hive.registerAdapter(UserLoggedInOrNotAdapter());
  Hive.registerAdapter(LoggedInUserDataAdapter());
  box = await getBox();

  userBox3 = await getUserData();
  if (box.get('yesorno')?.loggedInOrNot != null) {
    check = true;
  } else {
    check = false;
  }

  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // late Map currentUser;
  @override
  void initState() {
    super.initState();
    // hideSplash();
    // print(currentUser);
    // getUser();
  }

  hideSplash() async {
    await Future.delayed(Duration(seconds: 1), () {});
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => App()));
  }

  // getUser() async {
  //   final pref = await SharedPreferences.getInstance();
  //   var data = await pref.getString('user');
  //   print(data);
  //   if (currentUser != null) {
  //     currentUser = jsonDecode(data.toString());
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        // color: Vx.white,
        title: "Halso",
        restorationScopeId: 'root',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: Color.fromARGB(255, 255, 86, 182),
          appBarTheme: AppBarTheme(
            color: Color.fromARGB(255, 45, 54, 35),
          ),
          colorScheme: ThemeData().colorScheme.copyWith(
              primary: Color.fromARGB(255, 255, 86, 182), secondary: Color.fromARGB(255, 255, 86, 182)),
        ),
        // home: Splash(),
        // initialRoute: currentUser['_id'] != null ? '/' : '/login',
        initialRoute: check
            ? box.get('yesorno')?.loggedInOrNot
                ? '/'
                : '/login'
            : '/login',
        routes: {
          // '/': (context) => currentUser['_id'] != null ? App() : Login(),
          '/': (context) => App(
                data: userBox3,
              ),
          '/login': (context) => Login(),
          '/register': (context) => Register(),
          '/splash': (context) => Splash(),
          '/search': (context) => SearchScreen(),
          '/create': (context) => CreatePost(),
          // '/message': (context) => Messagescreen(),
        });
  }
}
