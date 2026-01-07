import 'dart:convert';
import 'dart:io';

import 'package:app/Components/backButton.dart';
import 'package:app/HiveDb/getBox.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:http/http.dart' as http;

class CreatePost extends StatefulWidget {
  const CreatePost({Key? key}) : super(key: key);

  @override
  State<CreatePost> createState() => _CreatePostState();
}

class _CreatePostState extends State<CreatePost> {
  final _formKey = GlobalKey<FormState>();
  late var content;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  dynamic userBox;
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
    }

    somefunc();
  }

  late var isThere = false;
  late File img;

  onUploadImage() async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse("https://backend-5akk.onrender.com/upload"),
    );
    Map<String, String> headers = {"Content-type": "multipart/form-data"};
    var timenow = DateTime.now();
    //  String nowtime = toString(timenow);
    var filename = "${timenow}${img.path.split('/').last}";
    request.files.add(
      http.MultipartFile(
        'file',
        img.readAsBytes().asStream(),
        img.lengthSync(),
        filename: filename,
      ),
    );
    request.headers.addAll(headers);
    // print("request: " + request.toString());
    var res = await request.send();
    return filename;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.1,
        centerTitle: true,
        leading: Back(),
        title: "New Post".text.color(Vx.gray600).semiBold.xl2.make(),
        actions: [
          InkWell(
            onTap: () async {
              if (isThere) {
                var name = await onUploadImage();
                var res = await http.post(
                    Uri.parse('https://backend-5akk.onrender.com/post/create'),
                    // headers: {'Content-Type': 'application/json'},
                    encoding: Encoding.getByName('utf-8'),
                    body: {
                      "userId": userBox?.get('userData')?.userId,
                      "desc": content,
                      "img": "posts/${name}"
                    });
              } else {
                var res = await http.post(
                    Uri.parse('https://backend-5akk.onrender.com/post/create'),
                    // headers: {'Content-Type': 'application/json'},
                    encoding: Encoding.getByName('utf-8'),
                    body: {
                      "userId": userBox?.get('userData')?.userId,
                      "desc": content
                    });
              }

              // print(res);
              // var resp = json.decode(res.body);
              // print(resp);
              Navigator.of(context).pushReplacementNamed('/');
              final snackBar = SnackBar(
                content: Text("Post created successfully!"),
                action: SnackBarAction(
                  label: 'Close',
                  onPressed: () {
                    // Some code to undo the change.
                  },
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            },
            child: "Post"
                .text
                .color(Vx.gray600)
                .bold
                .xl
                .color(Vx.blue500)
                .make()
                .p(5),
          ).p(14)
        ],
        iconTheme: IconThemeData(color: Vx.gray600),
      ),
      body: ListView(
        children: [
          Form(
            child: Column(
              children: [
                TextFormField(
                  onChanged: (value) {
                    content = value;
                  },
                  decoration: InputDecoration(
                      hintText: "Whatsapp......",
                      hintStyle: TextStyle(color: Vx.gray600)),
                ),
                Padding(padding: EdgeInsets.fromLTRB(0, 30, 0, 0)),
                ElevatedButton(
                  onPressed: () async {
                    // ignore: deprecated_member_use
                    PickedFile? pickedFile = (await ImagePicker().pickImage(
                      source: ImageSource.gallery,
                      maxWidth: 1800,
                      maxHeight: 1800,
                    )) as PickedFile?;
                    setState(() {
                      img = File(pickedFile!.path);
                      isThere = true;
                    });
                  },
                  child: Icon(
                    Icons.camera_alt_outlined,
                    color: Vx.red200,
                  ),
                  style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(Vx.red600),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)))),
                ),
                Container(
                  child: isThere
                      ? Image.file(
                          img,
                          width: 300,
                          height: 340,
                        )
                      : null,
                ).py(10),
              ],
            ),
          ).p(20)
        ],
      ),
    );
  }
}
