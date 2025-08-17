import 'package:realm_form/realm_form.dart';

class RegisterRequest extends FormRequest {
  @override
  Map<String, List<Rule>> rules() => {
    'email': [Required(), Email(), MaxLength(50)],
    'password': [Required(), MinLength(6)],
    'confirm_password': [Required(), Confirmed('password')],
  };

  @override
  Map<String, Map<String, String>> messages() => {
    'email': {
      'required': 'Email is required.',
      'email': 'Email format is invalid.',
    },
    'password': {
      'required': 'Password is required.',
      'minLength': 'Password must be at least 6 characters.',
    },
    'confirm_password': {
      'required': 'Confirm password is required.',
      'confirmed': 'Confirm password must match password.',
    },
  };
}
