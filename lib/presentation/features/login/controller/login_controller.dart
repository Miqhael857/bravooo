import 'package:bravoo/core/app/data_source/auth_datasource.dart';
import 'package:bravoo/core/app/payload/login_payload.dart';
import 'package:bravoo/core/app_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final authDataSourceProvider = Provider<AuthDataSource>((ref) {
  return AuthDataSourceImpl();
});

final loginControllerProvider =
    StateNotifierProvider<LoginController, AppState>((ref) {
      final auth = ref.read(authDataSourceProvider);
      return LoginController(auth: auth);
    });

class LoginController extends StateNotifier<AppState> {
  final AuthDataSource auth;

  LoginController({required this.auth}) : super(AppState.nothing);

  Future<void> login(String email, String password) async {
    state = AppState.busy;
    try {
      LoginPayload loginPayload = LoginPayload(
        email: email,
        password: password,
      );
      await auth.login(loginPayload);
      state = AppState.success;
    } catch (e) {
      state = AppState.failed;
    }
  }
}
