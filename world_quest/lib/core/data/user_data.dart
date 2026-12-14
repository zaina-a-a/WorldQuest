// USER INFO (temporary storage until we have a database)
class UserData {
  // FROM SIGN UP
  static String userName = '';
  static String profileName = '';

  static String email = '';

  // FROM ON BOARDING
  static String major = '';
  static List<String> interests = [];

  // CLEAR (for sign out)
  static void clear() {
    userName = '';
    profileName = '';
    email = '';
    major = '';
    interests = [];
  }
}
