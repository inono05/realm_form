import 'irule.dart';

class MaxLength extends Rule {
  final int max;
  MaxLength(this.max);

  @override
  bool validate(String value, Map<String, String> input) => value.length <= max;

  @override
  String defaultMessage(String field) => '$field must not exceed $max characters.';

  @override
  // TODO: implement name
  String get name => 'maxLength';
}