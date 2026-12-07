class RegisterViewmodel {
  // Confirm password and password field same password validation
  String? validatePasswords(
    String? value,
    String pwd,
  ) {
    if (value == null || value.isEmpty) {
      return "Enter password";
    }
    if (value != pwd) {
      return "Password donot match";
    }
    return null;
  }

  // validate gmail
  final gmailRegex = RegExp(r'^[a-zA-Z0-9.]+@gmail\.com$');

  String? validateGmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter your Gmail";
    }
    if (!gmailRegex.hasMatch(value)) {
      return "Enter a valid Gmail";
    }
    return null;
  }
}
