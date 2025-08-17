import 'irule.dart';

class MinLength extends Rule {
  final int min;
  MinLength(this.min);

  @override
  bool validate(String value, Map<String, String> input) => value.length >= min;

  @override
  String defaultMessage(String field) => '$field must be at least $min characters.';

  @override
  // TODO: implement name
  String get name => 'minLength';
}