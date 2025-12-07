
class MyFormValidator {
  static String? pin(String? val) {
    final value = val!.trim();

    if (value.isEmpty) return 'Required';

    if (value.length < 6) {
      return 'Pin must 6 digit';
    }

    return null;
  }

  static String? validatePassword(String? val, [String? exp]) {
    final value = val!.trim();

    if (value.isEmpty) return 'Password is required';

    if (!RegExp(exp ?? "^(?=.*[0-9])(?=.*[A-Za-z])(?=.{8,})").hasMatch(value)) {
      return 'Please enter a password that is at least 8 characters long, contains at least one letter and one number.';
    }

    return null;
  }

  static String? validatePhonenumber(String? value) {
    RegExp phoneNumberRegex = RegExp(r"^\d{10}$");
    // final RegExp phoneNumberRegex = RegExp(r'^\d{7,15}$');

    if (value?.isEmpty ?? true) {
      return 'Phone number is required';
    } else if (!phoneNumberRegex.hasMatch(value!)) {
      return 'Please enter a valid phone number';
    } else {
      return null;
    }
  }


  static String? validateEmail(String? val) {
    final value = val!.trim();
    if (value.isEmpty) return 'Email Address is Required';

    Pattern pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = RegExp(pattern as String);
    if (!(regex.hasMatch(value))) return 'Please enter a valid email address';
    return null;
  }

}
