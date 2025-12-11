import 'package:driver_app/features/auth/data/auth_models.dart';
import 'package:driver_app/features/auth/data/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authControllerProvider = StateNotifierProvider<AuthController, AsyncValue<AuthResponse?>>((ref) {
  return AuthController(ref.read(authRepositoryProvider));
});

class AuthController extends StateNotifier<AsyncValue<AuthResponse?>> {
  final AuthRepository _repository;

  AuthController(this._repository) : super(const AsyncValue.data(null));

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final response = await _repository.login(email, password);
      state = AsyncValue.data(response);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> onboardDriver(OnboardDriverRequest request) async {
    // Requires being logged in first (usually) or partial auth. 
    // Flow: Login (as User) -> Onboard (as Driver).
    // So state.value should have token
    
    if (state.value == null) {
       state = AsyncValue.error("Not Authenticated", StackTrace.current);
       return;
    }

    try {
      // In a real app we might set loading just for this operation, but reuse state for now
      // Or use a separate state variable.
      await _repository.onboardDriver(request, state.value!.token);
      // Success
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
