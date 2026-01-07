import 'dart:convert';

import 'package:app/Components/Post.dart';
import 'package:app/Components/back.dart';
import 'package:app/screens/App.dart';
import 'package:app/xmtpChat/protocol.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:http/http.dart' as http;

class Messagescreen extends StatefulWidget {
  const Messagescreen(this.data,this.userbox,{Key? key}) : super(key: key);
  final data;
  final userbox;
  @override
  State<Messagescreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<Messagescreen> {
  final _controller = TextEditingController();
  late var messages = [];
  late bool ok;
  final userId=userBox?.get('userData')?.userId;
  // final _mqttService = MQTTService(userBox?.get('userData')?.userId);
  var _mqttService;
  var otherUserId;
  

  @override
  void initState() {
    if (widget.data['user1'].toString()==userId.toString()){
        otherUserId=widget.data['user2'].toString();
  } else {
    otherUserId=widget.data['user1'].toString();
  }
    super.initState();
    fetch();
    _mqttService = MQTTService(userId.toString());
    _mqttService.onMessageReceived = (msg) {
      setState(() {
        // _messages.insert(0, msg);
        var m= {
          "chatId":widget.data['_id'].toString(),
          "from":userId.toString(),
          "to":otherUserId.toString(),
          "text":[msg.toString()]
        };
        print(msg);
        messages.add(m);
      });
    };
    _mqttService.connect(otherUserId);
  }

  final _formKey = GlobalKey<FormState>();

  fetch() async {
    _formKey.currentState?.validate();

    var res = await http.get(
        Uri.parse('https://backend-5akk.onrender.com/chat/message/get/${widget.data['_id']}'),
        headers: {
          "Accept": "application/json",
          "Access-Control_Allow_Origin": "*"
        });
    print('hi');
    print(widget.data);
    if (res.statusCode == 200) {
      print('hi');
      setState(() {
        messages = json.decode(res.body);
        print(messages);
        print('hi');
      });
    }
  }

  void _sendMessage() async{
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      _mqttService.sendMessage(otherUserId, text);
      _controller.clear();
    }
    var m= {
          "chatId":widget.data['_id'].toString(),
          "from":otherUserId.toString(),
          "to":userId.toString(),
          "text":[text.toString()]
        };
        // print(text);
        messages.add(m);
    var res = await http.post(
                    Uri.parse('https://backend-5akk.onrender.com/post/create'),
                    // headers: {'Content-Type': 'application/json'},
                    encoding: Encoding.getByName('utf-8'),
                    body: {
                      "from": userId.toString(),
                      "text": text,
                      "to": otherUserId.toString(),
                      "chatId":widget.data['_id'].toString(),
                    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 22, 23, 23),
      appBar: AppBar(
        leading: Transform.translate(
          offset: Offset(-10, 0),
          child: CustomBackButton()
          ),
        elevation: 0.0,
        toolbarHeight: 65,
        iconTheme: IconThemeData(color: Vx.gray600),
        title: Transform.translate(
          offset: Offset(-35, 0),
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
                                  'https://backend-5akk.onrender.com/images/person/noAvatar.jpg',
                                ))),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          "fdfdf".toString().text.bold.lg.gray300.size(20).make(),
                          "@fdfdfdff".text.gray400.size(14).make()
                        ],
                      ).px(10)
                    ],
                            ),
        ),
      ),
      body: Column(
        children: [
          Expanded(child: Container(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context,index) {
                return Stack(
                  children: [Align(

                    alignment: 
                    widget.userbox.get('userData')?.userId == messages[index]['from'] ?
                    Alignment.bottomRight : Alignment.bottomLeft,

                    child: Container(
                      decoration: BoxDecoration(
                        color: 
                        widget.userbox.get('userData')?.userId == messages[index]['from'] ?
                        const Color.fromARGB(255, 38, 76, 57): Color.fromARGB(255, 28, 30, 30),borderRadius: BorderRadius.circular(20)
                        ),
                      child: Text(messages[index]['text'][0].toString(), style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold ),).pLTRB(20, 10, 20, 10)).pLTRB(0, 0, 0, 5),
                  ),]
                )
                ;
              }),
          ).pLTRB(5,20,5,20)),
          SafeArea(
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(0, 0, 0, 0),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade600),
              ),
              child: Row(
                children: [
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'Type a message',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  // Icon(Icons.attach_file, color: Colors.grey),
                  // SizedBox(width: 4),
                  // Icon(Icons.camera_alt, color: Colors.grey),
                ],
              ),
            ),
          ),
          SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              _sendMessage();
              print(_controller.text);
              _controller.clear();
            },
            child: CircleAvatar(
              backgroundColor: const Color.fromARGB(0, 0, 0, 0),
              child: Icon(Icons.send, color: const Color.fromARGB(176, 255, 255, 255)),
            ),
          ),
        ],
      ),
    ),
  ),

        ],
      )
    );
  }
}
