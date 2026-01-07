// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class Header extends StatelessWidget {
  const Header({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(children: [
              "XXXXX".text.color(Color(0xFF77b027)).xl5.bold.make(),
              "xxxxxxxxxxxxx".text.lg.color(Vx.green200).make(),
            ]),
            InkWell(
              highlightColor: Vx.gray400,
              customBorder: CircleBorder(),
              onTap: () {
                Navigator.pushNamed(context, '/search');
              },
              child: Icon(
                Icons.search,
                color: Color(0xFF77b027),
              ).p(10).py(10),
            ).tooltip("Search"),
          ],
        ),
        Padding(padding: EdgeInsets.fromLTRB(0, 0, 0, 15))
      ],
    );
  }
}
