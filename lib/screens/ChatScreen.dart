import 'package:app/Components/Header.dart';
import 'package:app/Components/chatItem.dart';
import 'package:app/Components/chatUsersList.dart';
import 'package:app/HiveDb/getBox.dart';
import 'package:app/stateManagement/loadPosts.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with AutomaticKeepAliveClientMixin {

  @override
  bool get wantKeepAlive => true;

  List chats = [];
  dynamic condition;
  dynamic userBox;
  var loaded = false;

  @override
  void initState() {
    super.initState();
    
    this.fetch();
  }
  void fetch() async {
      userBox = await getUserData();
      print(userBox.get('userData')?.email);
      print(
          'hi');

      this.setState(() {
        userBox = userBox;
      });
      dynamic data = await loadChats(userBox?.get('userData')?.userId);
      if (this.mounted) {
        setState(() {
          chats = data;
          print(chats);
          loaded = true;
          if (chats.length==0) {
            condition = false;
          } else {
            condition=true;
          }
        });
      }
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Header(),
            loaded 
              ? 
              // Expanded(
              //     child: 
                  // Expanded(child: 
                   RefreshIndicator(
                    onRefresh: () async {
                      setState(() {
                        chats = [];
                        this.fetch();
                      });
                    },
                    child: UserListChat(chats,condition,userBox)
                    )
                    // )
                //   ,
                // )
              : CircularProgressIndicator()
            
            ],
        ).py(40).px(10),
      ),
    );
  }
}
