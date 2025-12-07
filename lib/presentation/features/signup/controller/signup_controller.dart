import 'package:bravoo/core/app/data_source/auth_datasource.dart';
import 'package:bravoo/core/app_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bravoo/core/app/payload/signup_payload.dart';
import 'package:flutter_riverpod/legacy.dart';

final authDataSourceProvider = Provider<AuthDataSource>((ref) {
  return AuthDataSourceImpl();
});

final signUpControllerProvider =
    StateNotifierProvider<SignupController, AppState>((ref) {
      final auth = ref.read(authDataSourceProvider);
      return SignupController(auth: auth);
    });

class SignupController extends StateNotifier<AppState> {
  final AuthDataSource auth;

  SignupController({required this.auth}) : super(AppState.nothing);

  Future<void> signup(String email, String password) async {
    state = AppState.busy;
    try {
      SignUpPayload signUpPayload = SignUpPayload(
        email: email,
        password: password,
      );
      await auth.signup(signUpPayload);
      state = AppState.success;
    } catch (e) {
      state = AppState.failed;
    }
  }
}
