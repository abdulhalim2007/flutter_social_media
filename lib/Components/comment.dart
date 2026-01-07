import 'package:app/screens/App.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:velocity_x/velocity_x.dart';

class Comment extends StatelessWidget {
  Comment({Key? key, this.comment}) : super(key: key);
  final comment;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                    border: Border.all(width: 1.6, color: Vx.gray500),
                    borderRadius: BorderRadius.circular(100)),
                child: CircleAvatar(
                  backgroundImage: NetworkImage(
                      'https://backend-5akk.onrender.com/images/${userBox?.get('userData')?.profilePicture}'),
                  radius: 20.0,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "@${comment["user"]["username"]}",
                        style: TextStyle(
                            color: Vx.gray300,
                            fontSize: 17,
                            fontWeight: FontWeight.bold),
                      ).pLTRB(0, 0, 10, 0),
                      Text(
                        'i day ago',
                        style: TextStyle(color: Colors.grey[500]),
                      ),
                    ],
                  ),
                  Container(
                    width: 300,
                    child: Text(
                      comment['desc'],
                      overflow: TextOverflow.visible,
                      style: TextStyle(fontSize: 17, color: Vx.gray300),
                    ),
                  )
                ],
              ).px(10),
            ],
          ).px(20),
          Divider(
            thickness: 1.1,
            color: Colors.grey[850],
          ).py(20),
        ],
      ),
    );
  }
}
