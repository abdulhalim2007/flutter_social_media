// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:app/Components/Header.dart';
import 'package:app/Components/Post.dart';
import 'package:app/stateManagement/loadPosts.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  List posts = [];

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    this.fetch();
  }

  void fetch() async {
    // var res = await http
    //     .get(Uri.parse('https://backend-5akk.onrender.com/post/all'), headers: {
    //   "Accept": "application/json",
    //   "Access-Control_Allow_Origin": "*"
    // });
    // if (res.statusCode == 200) {
    // print(json.decode(res.body));
    dynamic data = await loadPosts();
    if (this.mounted) {
      setState(() {
        posts = data;
        print(posts);
      });
    }
    // }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      // backgroundColor: Color(0xFF290536),
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Header(),
          mounted && posts.length != 0
              ? Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      setState(() {
                        posts = [];
                        this.fetch();
                      });
                    },
                    child: ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (context, index) {
                        return Post(posts[index]);
                      },
                    ),
                  ),
                )
              : CircularProgressIndicator()
        ],
      ).pLTRB(10, 40, 10, 0),
    );
  }
}
