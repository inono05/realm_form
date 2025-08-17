import 'package:realm_form/src/core/validations/rules/irule.dart';

abstract class FormRequest {
  Map<String, List<Rule>> rules();
  Map<String, Map<String, String>> messages();

  Map<String, String> validate(Map<String, String?> inputs) {
    final errors = <String, String>{};

    rules().forEach((field, fieldRules) {
      final value = inputs[field] ?? '';
      for (final rule in fieldRules) {
        if (!rule.validate(value, inputs as Map<String, String>)) {
          final ruleName = '$field.${rule.name}';
          errors[field] =
              messages()[field]?[ruleName] ?? rule.defaultMessage(field);
          break;
        }
      }
    });

    return errors;
  }
}
