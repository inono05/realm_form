import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'form_request.dart';
import 'input_validator.dart';

class AsyncState<T extends FormRequest>
    extends StateNotifier<AsyncValue<void>> {
  final T request;
  final InputValidator validator;
  final Ref ref;

  late final StateProvider<Map<String, String>> _valuesProvider;
  late final StateProvider<Map<String, String>> _errorsProvider;

  AsyncState(this.ref, this.request)
    : validator = InputValidator(request),
      super(const AsyncValue.data(null)) {
    _valuesProvider = StateProvider<Map<String, String>>(
      (_) => _initialValues(),
    );
    _errorsProvider = StateProvider<Map<String, String>>((_) => {});
  }

  static Map<String, String> _initialValues() => {};

  StateProvider<Map<String, String>> get valuesProvider => _valuesProvider;
  StateProvider<Map<String, String>> get errorsProvider => _errorsProvider;

  void updateField(String field, String value) {
    final current = ref.read(_valuesProvider.notifier);
    final updated = {...current.state, field: value};
    current.state = updated;

    final error = validator.validateField(field, updated);
    final errors = {...ref.read(_errorsProvider)};
    if (error != null) {
      errors[field] = error;
    } else {
      errors.remove(field);
    }
    ref.read(_errorsProvider.notifier).state = errors;
  }

  Future<void> submit(
    Future<void> Function(Map<String, String> data) onSuccess,
  ) async {
    final values = ref.read(_valuesProvider);
    final errors = validator.validate(values);
    ref.read(_errorsProvider.notifier).state = errors;

    if (errors.isEmpty) {
      state = const AsyncValue.loading();
      try {
        await onSuccess(values);
        state = const AsyncValue.data(null);
      } catch (e, st) {
        state = AsyncValue.error(e, st);
      }
    }
  }
}
