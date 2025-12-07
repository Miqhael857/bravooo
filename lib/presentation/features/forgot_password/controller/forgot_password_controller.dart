import 'package:bravoo/core/app/data_source/auth_datasource.dart';
import 'package:bravoo/core/app/payload/forgot_password_payload.dart';
import 'package:bravoo/core/app_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final authDataSourceProvider = Provider<AuthDataSource>((ref) {
  return AuthDataSourceImpl();
});

final forgotControllerProvider =
    StateNotifierProvider<ForgotController, AppState>((ref) {
      final auth = ref.read(authDataSourceProvider);
      return ForgotController(auth: auth);
    });

class ForgotController extends StateNotifier<AppState> {
  final AuthDataSource auth;

  ForgotController({required this.auth}) : super(AppState.nothing);

  Future<void> forgotPassword(String email) async {
    state = AppState.busy;
    try {
      ForgotPasswordPayload forgotPasswordPayload = ForgotPasswordPayload(
        email: email,
      );
      await auth.forgotPassword(forgotPasswordPayload);
      state = AppState.success;
    } catch (e) {
      state = AppState.failed;
    }
  }
}
