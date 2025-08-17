abstract class Rule{
  String get name;
  bool validate(String value, Map<String, String> inputs);
  String defaultMessage(String field);
}