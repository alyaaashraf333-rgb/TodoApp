abstract class AppValidator {

  static String? EmailvalidateRequired(String? value) {
    var emailRegex = RegExp(
        r"^[a-zA-Z0-9._]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$");
    if (!emailRegex.hasMatch(value ?? '')) {
      return 'Invalid Email';
    }
    return null;
  }

  static String? PasswordvalidateRequired(String? value) {
  if (value == null || value.isEmpty) {
  return 'This Field is Required';
  } else if (value.length < 6) {
  return 'Password must be at least 6 characters';
  }

  return null;
  }

  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'This Field is Required';
    }
    return null;
  }
}