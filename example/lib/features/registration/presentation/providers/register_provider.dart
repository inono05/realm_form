import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../form_requests/register_request.dart';
import 'package:realm_form/realm_form.dart';

final registerRequestProvider = Provider((ref) => RegisterRequest());

final registerFormProvider =
    StateNotifierProvider.autoDispose<
      AsyncState<RegisterRequest>,
      AsyncValue<void>
    >((ref) {
      final request = ref.read(registerRequestProvider);
      final inputState = AsyncState<RegisterRequest>(ref, request);
      return inputState;
    });

final registerValuesProvider = Provider((ref) {
  final inputState = ref.read(registerFormProvider.notifier);
  return ref.watch(inputState.valuesProvider);
});

final registerErrorsProvider = Provider((ref) {
  final inputState = ref.read(registerFormProvider.notifier);
  return ref.watch(inputState.errorsProvider);
});
