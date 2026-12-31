class InputValidator {
  InputValidator._();

  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  static String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Email is required';
    if (!_emailRegex.hasMatch(trimmed)) return 'Enter a valid email address';
    return null;
  }

  static String? validateNonEmpty(String? value, {String label = 'Field'}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return '$label cannot be empty';
    return null;
  }

  static String? validatePasswordStrength(String? value) {
    final text = value ?? '';
    if (text.length < 12) return 'Use at least 12 characters';
    if (!RegExp(r'[A-Z]').hasMatch(text)) return 'Include an uppercase letter';
    if (!RegExp(r'[a-z]').hasMatch(text)) return 'Include a lowercase letter';
    if (!RegExp(r'[0-9]').hasMatch(text)) return 'Include a number';
    if (!RegExp(r'[^A-Za-z0-9]').hasMatch(text)) {
      return 'Include a special character';
    }
    return null;
  }

  static bool isValidHttpsUrl(String value) {
    final uri = Uri.tryParse(value.trim());
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
  }
}
