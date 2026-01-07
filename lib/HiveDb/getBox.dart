import 'package:app/HiveDb/loggedInUserData.dart';
import 'package:app/HiveDb/userLoggedInOrNotModel.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive/hive.dart';

dynamic getBox() async {
  dynamic box = await Hive.openBox<UserLoggedInOrNot>('userLogged');
  return box;
}

dynamic getUserData() async {
  dynamic userBox = await Hive.openBox<LoggedInUserData>('userData');
  return userBox;
}

// dynamic getData() {
//   return 
// }
