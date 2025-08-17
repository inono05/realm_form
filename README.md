# Realm Form

A powerful and flexible form validation package for Flutter applications. Realm Form provides a clean and type-safe way to handle form validations with minimal boilerplate.

## Features

- 🚀 **Simple API** - Easy to implement and use
- 🛡 **Type-safe** - Built with strong typing in mind
- 🧩 **Extensible** - Create custom validation rules
- 📱 **Reactive** - Works seamlessly with Flutter's reactive framework
- 🧪 **Tested** - Comprehensive test coverage

## Installation

Add the following to your `pubspec.yaml`:

```yaml
dependencies:
  realm_form: ^0.0.2
```

Then run:
```bash
flutter pub get
```

## Usage

### 1. Create a Form Request

Extend the `FormRequest` class to define your form's validation rules and messages:

```dart
import 'package:realm_form/realm_form.dart';

class LoginFormRequest extends FormRequest {
  @override
  Map<String, List<Rule>> rules() {
    return {
      'email': [
        RequiredRule(),
        EmailRule(),
      ],
      'password': [
        RequiredRule(),
        MinLengthRule(6),
      ],
    };
  }

  @override
  Map<String, Map<String, String>> messages() {
    return {
      'email': {
        'email.required': 'Email is required',
        'email.email': 'Please enter a valid email',
      },
      'password': {
        'password.required': 'Password is required',
        'password.min': 'Password must be at least 6 characters',
      },
    };
  }
}
```

### 2. Use the Input Validator

Use the `InputValidator` to validate form fields:

```dart
final formRequest = LoginFormRequest();
final validator = InputValidator(formRequest);

// Validate entire form
final errors = validator.validate({
  'email': 'test@example.com',
  'password': 'password123',
});

// Or validate single field
final emailError = validator.validateField('email', {'email': 'test@example.com'});
```

### 3. Built-in Validation Rules

- `RequiredRule()` - Field is required
- `EmailRule()` - Valid email format
- `MinLengthRule(min)` - Minimum length
- `MaxLengthRule(max)` - Maximum length
- `PatternRule(regex)` - Custom regex pattern

### 4. Create Custom Rules

Extend the `Rule` class to create custom validation rules:

```dart
class CustomRule extends Rule {
  @override
  String get name => 'custom';

  @override
  bool validate(String value, Map<String, String> input) {
    // Your validation logic here
    return value.contains('custom');
  }

  @override
  String defaultMessage(String field) => '$field must contain "custom"';
}
```

## Example

Here's a complete example of using Realm Form in a Flutter app:

```dart
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  final _validator = InputValidator(LoginFormRequest());
  final Map<String, String> _errors = {};

  void _submit() {
    final formData = {
      'email': _emailController.text,
      'password': _passwordController.text,
    };
    
    final errors = _validator.validate(formData);
    
    if (errors.isEmpty) {
      // Form is valid, process submission
    } else {
      setState(() {
        _errors.clear();
        _errors.addAll(errors);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  errorText: _errors['email'],
                ),
              ),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  errorText: _errors['password'],
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
