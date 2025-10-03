class UserProfile2 {
  static final UserProfile2 _instance = UserProfile2._internal();

  String age = "";
  String height = "";
  String weight = "";
  String level = "";
  String gender = "";
  String goal = "";

  factory UserProfile2() {
    return _instance;
  }

  UserProfile2._internal();
}
