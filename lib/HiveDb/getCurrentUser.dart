import 'dart:convert';
import 'package:app/HiveDb/getBox.dart';
import 'package:http/http.dart' as http;

dynamic getData() async {
  // print(getPrefData());
  var userDataBox = await getUserData();
  // print(userDataBox.get('userData')?.userId);
  var _id = await userDataBox.get('userData')?.userId;
  var res = await http.get(
      Uri.parse(
          'https://mern-and-flutter-social-media.herokuapp.com/users/${_id}/get'),
      headers: {
        "Accept": "application/json",
        "Access-Control_Allow_Origin": "*"
      });
  if (res.statusCode == 200) {
    var resp = json.decode(res.body);
    print(resp);
    return resp;
    // print('hello');
    // if (mounted) {
    //   setState(() {
    //     currentUser = resp;
    //   });
    // }

    // print('hello');
    // print(currentUser['profilePicture']);
  }
}
