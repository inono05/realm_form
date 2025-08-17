import 'form_request.dart';

class InputValidator {
  final FormRequest request;

  InputValidator(this.request);

  Map<String, String> validate(Map<String, String> input) {
    return request.validate(input);
  }

  String? validateField(String field, Map<String, String> input) {
    final rules = request.rules()[field];
    if (rules == null) return null;

    final messages = request.messages()[field] ?? {};

    for (final rule in rules) {
      final value = input[field] ?? '';
      final isValid = rule.validate(value, input);
      if (!isValid) {
        final ruleName = '$field.${rule.name}';
        return messages[ruleName] ?? rule.defaultMessage(field);
      }
    }
    return null;
  }
}
