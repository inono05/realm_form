import 'irule.dart';

class Required extends Rule{
  @override
  String defaultMessage(String field) => '$field is required';

  @override
  // TODO: implement name
  String get name => 'required';

  @override
  bool validate(String value, Map<String, String> inputs) => value.trim().isNotEmpty;

}