import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class Register extends StatelessWidget {
  const Register({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Vx.black,
      body: Center(
        child: Container(
          height: 370,
          width: 400,
          decoration: BoxDecoration(
              color: Vx.gray900, borderRadius: BorderRadius.circular(15)),
          child: Column(
            children: [
              "Register".text.bold.gray200.xl2.make().pLTRB(0, 15, 0, 0),
              Form(
                child: Column(
                  // ignore: prefer_const_literals_to_create_immutables
                  children: [
                    // ignore: prefer_const_constructors
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Enter your Full Name",
                        hintStyle: TextStyle(color: Colors.grey[100]),
                        // focusedBorder: OutlineInputBorder(
                        //     borderSide: BorderSide(color: Vx.gray700),
                        //     borderRadius: BorderRadius.circular((15))),
                        // border: OutlineInputBorder(
                        //     borderSide: BorderSide(color: Vx.gray300),
                        //     borderRadius: BorderRadius.circular((10)))
                      ),
                    ).px12(),
                    Padding(padding: EdgeInsets.only(bottom: 10)),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Enter your email",
                        hintStyle: TextStyle(color: Colors.grey[100]),
                        // focusedBorder: OutlineInputBorder(
                        //     borderSide: BorderSide(color: Vx.gray700),
                        //     borderRadius: BorderRadius.circular((15))),
                        // border: OutlineInputBorder(
                        //     borderSide: BorderSide(color: Vx.gray300),
                        //     borderRadius: BorderRadius.circular((10)))
                      ),
                    ).px12(),
                    Padding(padding: EdgeInsets.only(bottom: 10)),
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Enter your password",
                        hintStyle: TextStyle(color: Colors.grey[100]),
                        // focusedBorder: OutlineInputBorder(
                        //     borderSide: BorderSide(color: Vx.gray700),
                        //     borderRadius: BorderRadius.circular((15))),
                        // border: OutlineInputBorder(
                        //     borderSide: BorderSide(color: Vx.gray300),
                        //     borderRadius: BorderRadius.circular((10)))
                      ),
                    ).px12(),
                    Padding(padding: EdgeInsets.only(bottom: 10)),
                    ElevatedButton(
                      onPressed: () {
                        // print('hi');
                      },
                      child: "Register".text.lg.make().p(10),
                    ),
                    InkWell(
                      onTap: () =>
                          Navigator.pushReplacementNamed(context, '/login'),
                      child: "Already have an account. Login here"
                          .text
                          .gray500
                          .make(),
                    ).p12(),
                  ],
                ).p16(),
              )
            ],
          ),
        ).pLTRB(32, 0, 32, 0),
      ),
    );
  }
}
