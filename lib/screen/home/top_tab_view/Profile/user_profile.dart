class UserProfile {
  static final UserProfile _instance = UserProfile._internal();

  String age = "";
  String height = "";
  String weight = "";
  String level = "";
  String daysPerWeek = "";
  String gender = "";
  String goal = "";

  factory UserProfile() {
    return _instance;
  }

  UserProfile._internal();
}
