import 'dart:convert';

import 'package:app/Components/Post.dart';
import 'package:app/Components/backButton.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:http/http.dart' as http;

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late var posts = [];
  late bool ok;
  @override
  void initState() {
    super.initState();
  }

  final _formKey = GlobalKey<FormState>();

  onSubmit(t) async {
    _formKey.currentState?.validate();

    var res = await http.get(
        Uri.parse('https://backend-5akk.onrender.com/post/search?query=${t}'),
        headers: {
          "Accept": "application/json",
          "Access-Control_Allow_Origin": "*"
        });
    if (res.statusCode == 200) {
      print(json.decode(res.body)['posts']);
      print('hi');
      setState(() {
        posts = json.decode(res.body)['posts'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Vx.black,
      appBar: AppBar(
        leading: Back(),
        elevation: 0.0,
        toolbarHeight: 70,
        iconTheme: IconThemeData(color: Vx.gray600),
        title: Form(
            key: _formKey,
            child: TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter some text';
                }
                return null;
              },
              onFieldSubmitted: onSubmit,
              autofocus: true,
              // ignore: prefer_const_constructors
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: Vx.gray600),
              ),
            )),
      ),
      body: posts.length != 0
          ? ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return Post(posts[index]);
              },
            ).p16()
          : "No post".text.make().p64(),
    );
  }
}
