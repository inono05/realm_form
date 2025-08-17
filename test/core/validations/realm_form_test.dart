import 'package:flutter_test/flutter_test.dart';
import 'package:realm_form/realm_form.dart';

// Mock Rule class for testing
class MockRule implements Rule {
  @override
  final String name;
  final String? customMessage;
  final bool Function(String, Map<String, String>)? validator;

  MockRule({required this.name, this.customMessage, this.validator});

  @override
  bool validate(String value, Map<String, String> input) {
    if (validator != null) return validator!(value, input);
    
    // Default validation logic based on rule name
    switch (name) {
      case 'required':
        return value.isNotEmpty;
      case 'email':
        return value.contains('@') && value.contains('.');
      case 'min:6':
        return value.length >= 6;
      default:
        return true;
    }
  }

  @override
  String defaultMessage(String field) => customMessage ?? '$field is invalid';
}

// Test implementation of FormRequest
class TestFormRequest extends FormRequest {
  @override
  Map<String, List<Rule>> rules() {
    return {
      'email': [MockRule(name: 'required'), MockRule(name: 'email')],
      'password': [MockRule(name: 'required'), MockRule(name: 'min:6')],
    };
  }

  @override
  Map<String, Map<String, String>> messages() {
    return {
      'email': {
        'email.required': 'Email is required',
        'email.email': 'Invalid email format',
      },
      'password': {
        'password.required': 'Password is required',
        'password.min': 'Password must be at least 6 characters',
      },
    };
  }
}

void main() {
  group('FormRequest', () {
    late TestFormRequest formRequest;

    setUp(() {
      formRequest = TestFormRequest();
    });

    test('should return empty errors when all validations pass', () {
      // Arrange
      final inputs = {'email': 'test@example.com', 'password': 'password123'};

      // Act
      final errors = formRequest.validate(inputs);

      // Assert
      expect(errors.isEmpty, isTrue);
    });

    test('should return error for invalid email', () {
      // Arrange
      final inputs = {'email': 'invalid-email', 'password': 'password123'};

      // Act
      final errors = formRequest.validate(inputs);

      // Assert
      expect(errors.containsKey('email'), isTrue);
      expect(errors['email'], 'Invalid email format');
    });
    
    test('should return error for empty email', () {
      // Arrange
      final inputs = {'email': '', 'password': 'password123'};

      // Act
      final errors = formRequest.validate(inputs);

      // Assert
      expect(errors.containsKey('email'), isTrue);
      expect(errors['email'], 'Email is required');
    });

    test('should return error for short password', () {
      // Arrange
      final inputs = {'email': 'test@example.com', 'password': '123'};

      // Act
      final errors = formRequest.validate(inputs);

      // Assert
      expect(errors.containsKey('password'), isTrue);
      // The actual message comes from the defaultMessage since we didn't provide a custom message for min:6
      expect(errors['password'], 'password is invalid');
    });
  });

  group('InputValidator', () {
    late InputValidator validator;
    late TestFormRequest formRequest;

    setUp(() {
      formRequest = TestFormRequest();
      validator = InputValidator(formRequest);
    });

    test('validate() should return empty errors when all validations pass', () {
      // Arrange
      final inputs = {'email': 'test@example.com', 'password': 'password123'};

      // Act
      final errors = validator.validate(inputs);

      // Assert
      expect(errors.isEmpty, isTrue);
    });

    test('validateField() should return null for valid field', () {
      // Arrange
      final inputs = {'email': 'test@example.com', 'password': 'password123'};

      // Act
      final error = validator.validateField('email', inputs);

      // Assert
      expect(error, isNull);
    });

    test('validateField() should return error message for invalid field', () {
      // Arrange
      final inputs = {'email': 'invalid-email', 'password': 'password123'};

      // Act
      final error = validator.validateField('email', inputs);

      // Assert
      expect(error, isNotNull);
      expect(error, 'Invalid email format');
    });
    
    test('validateField() should return error for empty password', () {
      // Arrange
      final inputs = {'email': 'test@example.com', 'password': ''};

      // Act
      final error = validator.validateField('password', inputs);

      // Assert
      expect(error, isNotNull);
      expect(error, 'Password is required');
    });

    test('validateField() should return null for non-existent field', () {
      // Arrange
      final inputs = {'non_existent': 'value'};

      // Act
      final error = validator.validateField('non_existent', inputs);

      // Assert
      expect(error, isNull);
    });
  });
}
