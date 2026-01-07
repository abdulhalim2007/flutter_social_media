// import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
part 'loggedInUserData.g.dart';

@HiveType(typeId: 2)
class LoggedInUserData extends HiveObject {
  @HiveField(0)
  late final dynamic userId;

  @HiveField(1)
  late final String username;

  @HiveField(2)
  late final String fullName;

  @HiveField(3)
  late final String email;

  @HiveField(4)
  late final String profilePicture;

  @HiveField(5)
  late final String coverPicture;

  @HiveField(6)
  late final List followers;

  @HiveField(7)
  late final List following;
}
