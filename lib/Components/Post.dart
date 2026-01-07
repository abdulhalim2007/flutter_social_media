// ignore_for_file: unnecessary_const

import 'package:app/HiveDb/getBox.dart';
import 'package:app/stateManagement/loadPosts.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:http/http.dart' as http;

import 'package:app/Components/comment.dart';

class Post extends StatefulWidget {
  const Post(this.post, {Key? key}) : super(key: key);

  final post;

  @override
  State<Post> createState() => _PostState();
}

class _PostState extends State<Post> with AutomaticKeepAliveClientMixin {
  dynamic userBox;
  late bool is_liked = false;
  late bool loaded = false;
  late bool likeLoaded = false;
  var like_count = 0;
  late var comments = [];
  @override
  void initState() {
    super.initState();
    void somefunc() async {
      // print(widget.post['userId']);
      userBox = await getUserData();
      // print(userBox.get('userData')?.email);
      print(
          'jkfjdslkfjksdfsdfjlksdjflkjdskfjsdkfjksldjfklsjdfkljsdkfjfkdfjcd;lksodfjsljsldjflkjdlfmsdkfjskl;dfj;sdjflsdkjflksdjfj');

      this.setState(() {
        userBox = userBox;
        is_liked =
            widget.post['likes'].contains(userBox.get('userData')?.userId);
        like_count = widget.post['likes'].length;
        likeLoaded = true;
      });
    }

    somefunc();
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
    dynamic data = await getComments(widget.post['_id']);
    if (this.mounted) {
      setState(() {
        comments = data;
        print("this i sa random string please ignore");
        print(comments);
        loaded = true;
      });
    }
    // }
    // return data;
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final MediaQueryData mediaQueryData = MediaQuery.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
              decoration: BoxDecoration(
                  // color: Color(0xFF17032b),
                  color: Colors.grey[900],
                  // border: Border.all(color: Colors.red),
                  borderRadius: BorderRadius.circular(15)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: NetworkImage(
                                      'https://backend-5akk.onrender.com/images/${widget.post["userId"]["profilePicture"].toString()}',
                                    ))),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              widget.post['userId']['fullName']
                                  .toString()
                                  .text
                                  .bold
                                  .lg
                                  .white
                                  .make(),
                              "@${widget.post['userId']['username'].toString()}"
                                  .text
                                  .gray400
                                  .make()
                            ],
                          ).px(5)
                        ],
                      ),
                      Row(
                        children: [
                          userBox?.get('userData')?.userId ==
                                  widget.post['userId']['_id']
                              ? InkWell(
                                  onTap: () async {
                                    await http.delete(Uri.parse(
                                        "https://backend-5akk.onrender.com/post/${widget.post['_id']}/${userBox?.get('userData')?.userId}"));

                                    Navigator.of(context)
                                        .pushReplacementNamed('/');
                                    final snackBar = SnackBar(
                                      content: const Text(
                                          "Post deleted successfully!"),
                                      action: SnackBarAction(
                                        label: 'Close',
                                        onPressed: () {
                                          // Some code to undo the change.
                                        },
                                      ),
                                    );
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(snackBar);
                                  },
                                  child: const Icon(
                                    Icons.delete,
                                    color: Vx.red500,
                                  ),
                                )
                              : const Text(""),
                          InkWell(
                            onTap: () {},
                            child: const Icon(
                              Icons.bookmark_outline,
                              color: Vx.gray400,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  const Divider(
                    color: Vx.gray400,
                  ),
                  widget.post['desc'].toString().text.white.lg.make().p(10),
                  Container(
                    child: widget.post["img"] == null
                        ? const Padding(padding: const EdgeInsets.all(0))
                        : Image.network(
                            'https://backend-5akk.onrender.com/images/${widget.post["img"].toString()}',
                          ),
                  ).py(10),
                  const Divider(
                    color: Vx.gray400,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () async {
                              if (is_liked) {
                                like_count -= 1;
                                widget.post['likes']
                                    .remove(userBox.get('userData')?.userId);
                              } else if (!is_liked) {
                                like_count += 1;
                                widget.post['likes']
                                    .add(userBox.get('userData')?.userId);
                              }
                              is_liked = !is_liked;
                              setState(() {});
                              var res = await http.put(Uri.parse(
                                  'https://backend-5akk.onrender.com/post/like/${widget.post["_id"]}/${userBox.get('userData')?.userId}'));
                            },
                            child: is_liked
                                ? const Icon(Icons.favorite, color: Colors.pink)
                                : const Icon(
                                    Icons.favorite_outline,
                                    color: Vx.white,
                                  ),
                          ),
                          // likeLoaded?
                          "${like_count}".text.white.make().pLTRB(5, 0, 0, 0)
                          // : SizedBox(
                          //     height: 5,
                          //     width: 10,
                          //     child: CircularProgressIndicator(
                          //       strokeWidth: 1,
                          //     ).pLTRB(5, 0, 0, 0),
                          //   )
                        ],
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: mediaQueryData.viewInsets,
                            child: InkWell(
                              onTap: () async {
                                setState(() {
                                  loaded = true;
                                });
                                print(loaded);
                                var hgt =
                                    (MediaQuery.of(context).size.height / 10) *
                                        6;
                                showModalBottomSheet<void>(
                                  isScrollControlled: true,
                                  context: context,
                                  builder: (BuildContext context) {
                                    return SizedBox(
                                      height: hgt,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Comments ${comments.length}',
                                                style: TextStyle(
                                                    color: Color(0xFF77b027),
                                                    fontWeight: FontWeight.w900,
                                                    fontSize: 20),
                                              ).py(10),
                                              InkWell(
                                                onTap: () =>
                                                    {Navigator.pop(context)},
                                                child: Icon(
                                                  Icons.close,
                                                  color: Colors.white,
                                                ),
                                              )
                                            ],
                                          ).px(30).py(20),
                                          const Divider(
                                            thickness: 4,
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              loaded
                                                  ? Container(
                                                      height: 330,
                                                      child: comments.length ==
                                                              0
                                                          ? const Center(
                                                              child: const Text(
                                                                "No comments yet :(",
                                                                style:
                                                                    const TextStyle(
                                                                        fontSize:
                                                                            17),
                                                              ),
                                                            )
                                                          : ListView.builder(
                                                              scrollDirection:
                                                                  Axis.vertical,
                                                              shrinkWrap: true,
                                                              itemCount:
                                                                  comments
                                                                      .length,
                                                              itemBuilder:
                                                                  (context,
                                                                      index) {
                                                                return Comment(
                                                                  comment:
                                                                      comments[
                                                                          index],
                                                                );
                                                              },
                                                            ),
                                                    )
                                                  : const CircularProgressIndicator(),
                                              const Divider(),
                                              TextFormField(
                                                scrollPadding: EdgeInsets.only(
                                                    bottom:
                                                        MediaQuery.of(context)
                                                            .viewInsets
                                                            .bottom),
                                                decoration:
                                                    const InputDecoration(
                                                        label: const Text(
                                                            "Add a comment..")),
                                                // onTap: () {
                                                //   hgt = (MediaQuery.of(context)
                                                //               .size
                                                //               .height /
                                                //           100) *
                                                //       95;
                                                // },
                                                onFieldSubmitted: (val) async {
                                                  // print(val);
                                                  hgt = (MediaQuery.of(context)
                                                              .size
                                                              .height /
                                                          100) *
                                                      60;
                                                  var res = await http.post(
                                                      Uri.parse(
                                                          'https://backend-5akk.onrender.com/post/comment/add'),
                                                      body: {
                                                        "user": userBox
                                                            .get("userData")
                                                            ?.userId,
                                                        "desc": val,
                                                        "postId":
                                                            widget.post["_id"]
                                                      });
                                                },
                                              ).px(20),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ).backgroundColor(Vx.black);
                                  },
                                );
                              },
                              child: const Icon(
                                Icons.comment_outlined,
                                color: Vx.white,
                              ),
                            ),
                          ),
                          loaded
                              ? "${comments.length}"
                                  .text
                                  .white
                                  .make()
                                  .pLTRB(5, 0, 0, 0)
                              : SizedBox(
                                  height: 5,
                                  width: 10,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 1,
                                  ).pLTRB(5, 0, 0, 0),
                                )
                        ],
                      ),
                    ],
                  ).p(10)
                ],
              ).p(10))
          .py(5)
    ]);
  }
}
