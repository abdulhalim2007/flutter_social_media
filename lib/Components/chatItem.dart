import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class ChatItem extends StatelessWidget {
  const ChatItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: RefreshIndicator(
        onRefresh: () async {},
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) {
            return SizedBox(
              height: 77,
              child: FittedBox(
                alignment: Alignment.topRight,
                child: Container(
                  child: Text(
                    "hi",
                    style: TextStyle(color: Colors.white),
                  ).p12(),
                  decoration: BoxDecoration(
                    color: Color(0xFF77b027),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ).pLTRB(20, 0, 20, 20),
              ),
            );
          },
        ),
      ),
    );
  }
}
