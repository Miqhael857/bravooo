import 'package:bravoo/core/app/data_source/auth_datasource.dart';
import 'package:bravoo/core/app_state.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:google_sign_in/google_sign_in.dart';

final googleSignInProvider = Provider<GoogleSignIn>((ref) {
  final googleSignIn = GoogleSignIn.instance;
  googleSignIn.initialize(
    clientId: dotenv.env['BRAVOO_IOS_CLIENT_ID'],
    serverClientId: dotenv.env['BRAVOO_WEB_CLIENT_ID'],
  );
  return googleSignIn;
});

final authDataSourceProvider = Provider<AuthDataSource>((ref) {
  final googleSignIn = ref.read(googleSignInProvider);
  return AuthDataSourceImpl(googleSignIn: googleSignIn);
});

final googleControllerProvider =
    StateNotifierProvider<GoogleSignupController, AppState>((ref) {
      final auth = ref.read(authDataSourceProvider);
      return GoogleSignupController(auth: auth);
    });

class GoogleSignupController extends StateNotifier<AppState> {
  final AuthDataSource auth;

  GoogleSignupController({required this.auth}) : super(AppState.nothing);

  Future<void> googleSignup() async {
    state = AppState.busy;
    try {
      await auth.google();
      state = AppState.success;
    } catch (e) {
      state = AppState.failed;
    }
  }
}
