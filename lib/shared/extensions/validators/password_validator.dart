String? passwordValidation(String? value) {
  final text = (value ?? '').trim();

  if (text.isEmpty) {
    return "Password is required";
  }
  final hasLetters = text.contains(RegExp(r'[a-zA-Z]'));
  final hasNumbers = text.contains(RegExp(r'[0-9]'));

  if (hasLetters && hasNumbers && text.length >= 8) {
    return null;
  }
  return 'Weak Password';
}

