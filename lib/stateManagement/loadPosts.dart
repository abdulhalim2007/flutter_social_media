import 'dart:convert';
import 'package:http/http.dart' as http;

dynamic loadPosts() async {
  late dynamic posts = [];
  var res = await http
      .get(Uri.parse('https://backend-5akk.onrender.com/post/all'), headers: {
    "Accept": "application/json",
    "Access-Control_Allow_Origin": "*"
  });
  if (res.statusCode == 200) {
    // print(json.decode(res.body));
    posts = json.decode(res.body);
  }

  return posts;
}

dynamic loadPostsOfUser(id) async {
  late dynamic posts = [];
  print(id);
  print('id');
  print('id');
  var res = await http.get(
      Uri.parse('https://backend-5akk.onrender.com/post/all/${id}'),
      headers: {
        "Accept": "application/json",
        "Access-Control_Allow_Origin": "*"
      });
  if (res.statusCode == 200) {
    print(json.decode(res.body));
    posts = json.decode(res.body);
  }

  return posts;
}

dynamic getComments(id) async {
  late dynamic comments = [];
  print(id);
  print('id');
  print('id');
  var res = await http.get(
      Uri.parse('https://backend-5akk.onrender.com/post/comment/get/${id}'),
      headers: {
        "Accept": "application/json",
        "Access-Control_Allow_Origin": "*"
      });
  if (res.statusCode == 200) {
    print(json.decode(res.body));
    comments = json.decode(res.body);
  }

  return comments;
}

dynamic loadChats(id) async {
  late dynamic chats = [];
  var res = await http
      .get(Uri.parse('https://backend-5akk.onrender.com/chat/get/${id}'), headers: {
    "Accept": "application/json",
    "Access-Control_Allow_Origin": "*"
  });
  if (res.statusCode == 200) {
    // print(json.decode(res.body));
    chats = json.decode(res.body);
  }

  return chats;
}
