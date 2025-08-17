import 'irule.dart';

class Email extends Rule {
  final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  @override
  String defaultMessage(String field) => '$field must be a valid email address';

  @override
  // TODO: implement name
  String get name => 'email';

  @override
  bool validate(String value, Map<String, String> inputs) =>
      _emailRegex.hasMatch(value);
}
