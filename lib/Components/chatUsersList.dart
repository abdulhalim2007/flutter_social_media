import 'package:app/screens/messagescreen.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class UserListChat extends StatefulWidget {
  const UserListChat(this.chats,this.condition,this.userbox,{Key? key}) : super(key: key);
   final chats;
   final condition;
   final userbox;

  @override
  State<UserListChat> createState() => _UserListChatState();
}

class _UserListChatState extends State<UserListChat> {


 
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Container(
        //   padding: EdgeInsets.symmetric(horizontal: 16.0),
        //   decoration: BoxDecoration(
        //     color: Colors.lightGreenAccent.withOpacity(0.2), // Background color
        //     borderRadius: BorderRadius.circular(30.0), // Curved edges
        //   ),
        //   child: TextField(
        //     // scrollPadding: EdgeInsets.only(
        //     //     bottom: MediaQuery.of(context).viewInsets.bottom),
        //     decoration: InputDecoration(
        //         // Remove the default border
        //         hintText: 'Enter text here',
        //         hintStyle: TextStyle(color: Colors.grey[400])),
        //   ),
        // ),
        Expanded(
          child: 
          widget.condition ?
          Container(
            width: 400,
            height: 660,
            decoration: BoxDecoration(
                // color: Color(0xFF17032b),
                color: Colors.grey[900],
                // border: Border.all(color: Colors.red),
                borderRadius: BorderRadius.circular(15)),
            // child: Text('hi'),
            // child: ListView.builder(
            //   itemCount: 20,
            //   itemBuilder: (context, index) {
            //     return ListTile(
            //       title: Text('Item $index'),
            //     );
            //   },
            // ),
            child: 
            
            ListView.builder(
                itemCount: widget.chats.length,
                itemBuilder: (context, index) {
                  var username=widget.chats[index]['user2']['username'].toString();
                  var fullname=widget.chats[index]['user2']['fullName'].toString();
                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(5), 
                      focusColor: Colors.greenAccent.withAlpha(30), 
                      onTap: () => {
                        // Navigator.pushNamed(context, '/message')
                        Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Messagescreen(widget.chats[index],widget.userbox),
                        ),
                      )
                      },
                      child:  Container(
                          
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                        fit: BoxFit.cover,
                                        image: NetworkImage(
                                          'https://backend-5akk.onrender.com/images/${widget.chats[index]['user2']['profilePicture'].toString()}',
                                        ))),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  "${fullname}".toString().text.bold.lg.white.make(),
                                  "@${username}".text.gray400.make()
                                ],
                              ).px(10)
                            ],
                          ),
                        ).pLTRB(20, 5, 20, 5),
                    ),
                  );
                })
          ) : 
              Container(
              width: 400,
              height: 560,
              decoration: BoxDecoration(
                  // color: Color(0xFF17032b),
                  color: Colors.grey[900],
                  // border: Border.all(color: Colors.red),
                  borderRadius: BorderRadius.circular(15)),
              // child: Text('hi'),
              // child: ListView.builder(
              //   itemCount: 20,
              //   itemBuilder: (context, index) {
              //     return ListTile(
              //       title: Text('Item $index'),
              //     );
              //   },
              // ),
              child: ListView(
            children: [
              Text("sorry no chats:(", style: TextStyle(color: Colors.white, fontSize: 30),).centered()
            ,]
            )
          ) 
        ).pLTRB(10, 20, 10, 10)
      ],
    );
  }
}
