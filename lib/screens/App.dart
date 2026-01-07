// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:app/Components/floatingButton.dart';
import 'package:app/HiveDb/getBox.dart';
import 'package:app/main.dart';
import 'package:app/screens/ChatScreen.dart';
import 'package:app/screens/HomeScreen.dart';
import 'package:app/screens/ProfileScreen.dart';
import 'package:app/screens/SettingScreen.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:http/http.dart' as http;

dynamic userBox;
bool useMaterial3 = true;

class App extends StatefulWidget {
  final dynamic data;
  const App({Key? key, this.data}) : super(key: key);
  @override
  _AppState createState() => _AppState();
}

class _AppState extends State<App> with TickerProviderStateMixin {
  // dynamic data;
  // _AppState({this.data});
  int currentIndex = 0;
  // dynamic getsomething() {
  //   return data;
  // }
  // ignore: prefer_final_fields

  late PageController pageController;
  late AnimationController _animationController = AnimationController(
      duration: Duration(
        milliseconds: 50,
      ),
      vsync: this,
      lowerBound: 0.0,
      upperBound: 0.2)
    ..addListener(() {
      setState(() {});
    });

  @override
  void initState() {
    super.initState();

    pageController = PageController();
    void somefunc() async {
      userBox = await getUserData();
      print(userBox.get('userData')?.email);
      print(
          'jkfjdslkfjksdfsdfjlksdjflkjdskfjsdkfjksldjfklsjdfkljsdkfjfkdfjcd;lksodfjsljsldjflkjdlfmsdkfjskl;dfj;sdjflsdkjflksdjfj');
    }

    somefunc();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  _onTapped(int index) {
    setState(() {
      currentIndex = index;
    });
    pageController.jumpToPage(currentIndex);
  }

  void onPageChanged(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    ProfileScreen(),
    ChatScreen(),
    SettingScreen(data2: userBox)
  ];
  @override
  Widget build(BuildContext context) {
    double scale = 1 - _animationController.value;
    return Scaffold(
      extendBody: true,
      // extendBodyBehindAppBar: true,
      // backgroundColor: Colors.black,
      floatingActionButton: currentIndex == 0
          ? GestureDetector(
              onTapDown: OnTapDown,
              onTapUp: OnTapUp,
              onTapCancel: OnTapCancel,
              child: Transform.scale(
                scale: scale,
                child: FloatingActionButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/create');
                  },
                  child: Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                  backgroundColor: Color(0xFF77b027),
                  // backgroundColor: Colors.white,
                  tooltip: "Create Post",
                ),
              ),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Vx.gray900.withOpacity(0.70),
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        selectedItemColor: Color.fromARGB(255, 255, 104, 177),
        selectedFontSize: 14,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        selectedIconTheme: IconThemeData(size: 30),
        onTap: _onTapped,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_outlined,
              color: Colors.grey[300],
            ),
            activeIcon: Icon(Icons.home_rounded),
            label: "Home",
          ),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.person_outline,
                color: Colors.grey[300],
              ),
              activeIcon: Icon(Icons.person),
              label: "Profile"),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.chat_outlined,
                color: Colors.grey[300],
              ),
              activeIcon: Icon(Icons.chat),
              label: "Chat"),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.settings_outlined,
                color: Colors.grey[300],
              ),
              activeIcon: Icon(Icons.settings),
              label: "Setting"),
        ],
      ),

      body: PageView(
        children: _widgetOptions,
        controller: pageController,
        onPageChanged: onPageChanged,
      ),
    );
  }

  OnTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  OnTapUp(TapUpDetails details) {
    _animationController.reverse();
  }

  OnTapCancel() {
    _animationController.reverse();
  }
}
