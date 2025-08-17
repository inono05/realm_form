import 'irule.dart';

class Confirmed extends Rule {
  final String otherField;
  Confirmed(this.otherField);

  @override
  bool validate(String value, Map<String, String> input) => value == input[otherField];

  @override
  String defaultMessage(String field) => '$field must match $otherField.';

  @override
  // TODO: implement name
  String get name => 'confirmed';
}