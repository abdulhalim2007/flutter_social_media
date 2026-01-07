// import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
part 'userLoggedInOrNotModel.g.dart';

@HiveType(typeId: 1)
class UserLoggedInOrNot extends HiveObject {
  @HiveField(0)
  late bool loggedInOrNot;
}
