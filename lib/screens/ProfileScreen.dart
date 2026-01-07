// ignore_for_file: prefer_const_constructors

import 'package:app/Components/Header.dart';
import 'package:app/Components/Post.dart';
import 'package:app/HiveDb/getBox.dart';
import 'package:app/stateManagement/loadPosts.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with AutomaticKeepAliveClientMixin {
  List posts = [];
  dynamic userBox;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    void somefunc() async {
      userBox = await getUserData();
      print(userBox.get('userData')?.email);
      print(
          'jkfjdslkfjksdfsdfjlksdjflkjdskfjsdkfjksldjfklsjdfkljsdkfjfkdfjcd;lksodfjsljsldjflkjdlfmsdkfjskl;dfj;sdjflsdkjflksdjfj');

      this.setState(() {
        userBox = userBox;
      });
      dynamic data = await loadPostsOfUser(userBox?.get('userData')?.userId);
      if (this.mounted) {
        setState(() {
          posts = data;
          // print(posts);
        });
      }
    }

    somefunc();
  }

  void fetch() async {
    // var res = await http.get(Uri.parse(
    //     'https://backend-5akk.onrender.com/post/all/${userBox?.get('userData')?.userId}'));

    dynamic data = await loadPostsOfUser(userBox?.get('userData')?.userId);
    if (this.mounted) {
      setState(() {
        posts = data;
        // print(posts);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Expanded(
        child: Column(
          children: [
            Header(),
            userBox != null
                ?
                // Stack(children: <Widget>[
                //     Container(
                //       margin: EdgeInsets.only(top: 30),
                //       child: ClipRRect(
                //           borderRadius: BorderRadius.circular(20.0),
                //           child: Image.network(
                //               'https://backend-5akk.onrender.com/images/${userBox?.get('userData')?.coverPicture}')),
                //     ),
                //     Align(
                //       alignment: Alignment.center,
                //       child: CircleAvatar(
                //         radius: 100.0,
                //         backgroundImage: NetworkImage(
                //             'https://backend-5akk.onrender.com/images/${userBox?.get('userData')?.profilePicture}'),
                //         backgroundColor: Colors.grey,
                //       ),
                //     )
                //   ])
        
                Container(
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: NetworkImage(
                                'https://backend-5akk.onrender.com/images/${userBox?.get('userData')?.coverPicture}'),
                            fit: BoxFit.cover)),
                    child: Container(
                      width: double.infinity,
                      height: 175,
                      child: Container(
                        alignment: Alignment(0.0, 2.5),
                        child: Container(
                          decoration: BoxDecoration(
                              border: Border.all(width: 5, color: Colors.white),
                              borderRadius: BorderRadius.circular(100)),
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(
                                'https://backend-5akk.onrender.com/images/${userBox?.get('userData')?.profilePicture}'),
                            radius: 60.0,
                          ),
                        ),
                      ),
                    ),
                  )
        
                // Stack(
                //     alignment: Alignment.topCenter,
                //     children: [
                //       Container(
                //         width: 275,
                //         height: 175,
                //         decoration: BoxDecoration(
                //             color: Colors.white, shape: BoxShape.rectangle),
                //         child: Container(
                //           width: 200,
                //           height: 100,
                //           decoration: BoxDecoration(
                //               shape: BoxShape.circle,
                //               image: DecorationImage(
                //                   fit: BoxFit.cover,
                //                   image: NetworkImage(
                //                       'https://backend-5akk.onrender.com/images/${userBox?.get('userData')?.coverPicture}'))),
                //         ).p(5),
                //       ),
                //       Container(
                //         width: 175,
                //         height: 175,
                //         decoration: BoxDecoration(
                //             color: Colors.white, shape: BoxShape.circle),
                //         child: Container(
                //           width: 100,
                //           height: 100,
                //           decoration: BoxDecoration(
                //               shape: BoxShape.circle,
                //               image: DecorationImage(
                //                   fit: BoxFit.cover,
                //                   image: NetworkImage(
                //                       'https://backend-5akk.onrender.com/images/${userBox?.get('userData')?.profilePicture}'))),
                //         ).p(5),
                //       )
                //     ],
                //   )
        
                : Text("Loading"),
            "${userBox?.get('userData')?.fullName}"
                .text
                .color(Vx.gray600)
                .bold
                .xl2
                .make()
                .pLTRB(0, 50, 0, 10),
            "@${userBox?.get('userData')?.username}"
                .text
                .xl
                .color(Vx.gray500)
                .make(),
            Divider(
              color: Vx.gray400,
              thickness: 3,
            ).py(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                "Followers 569k".text.bold.xl.underline.color(Vx.gray600).make(),
                "Following 128".text.bold.xl.underline.color(Vx.gray600).make(),
              ],
            ).px(20),
            Padding(padding: EdgeInsets.fromLTRB(0, 0, 0, 20)),
            Divider(
              color: Vx.gray400,
              thickness: 3,
            ).py(10),
            Row(
              children: [
                "${userBox?.get('userData')?.fullName}'s posts: "
                    .text
                    .bold
                    .lg
                    .color(Vx.gray600)
                    .make(),
              ],
            ),
            mounted
                // && posts.length != 0
                ? 
                // ListView.builder(
                //         shrinkWrap: true,
                //         itemCount: posts.length,
                //         itemBuilder: (context, index) {
                //           return Post(posts[index]);
                //         },
                //       )
                Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        setState(() {
                          posts = [];
                          this.fetch();
                        });
                      },
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: posts.length,
                        itemBuilder: (context, index) {
                          return Post(posts[index]);
                        },
                      ),
                    ),
                  )
                : CircularProgressIndicator()
          ],
        ).py(40).px(10),
      ),
    );
  }
}
