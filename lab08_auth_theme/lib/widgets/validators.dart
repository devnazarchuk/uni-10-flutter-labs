final _emailRegExp = RegExp(
  r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
);

/// Усі поля обов'язкові до заповнення.
String? validateRequired(
  String? value, {
  String message = 'This field is required',
}) {
  if (value == null || value.trim().isEmpty) {
    return message;
  }
  return null;
}

/// Перевірка правильності вводу email.
String? validateEmail(String? value) {
  final requiredError = validateRequired(value);
  if (requiredError != null) {
    return requiredError;
  }
  if (!_emailRegExp.hasMatch(value!.trim())) {
    return 'Enter a valid email address';
  }
  return null;
}

/// Довжина пароля повинна бути не менше 7 символів.
String? validatePassword(String? value) {
  final requiredError = validateRequired(value);
  if (requiredError != null) {
    return requiredError;
  }
  if (value!.length < 7) {
    return 'Password must be at least 7 characters';
  }
  return null;
}
