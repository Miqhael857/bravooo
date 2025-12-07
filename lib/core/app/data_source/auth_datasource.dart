import 'package:bravoo/core/app/payload/forgot_password_payload.dart';
import 'package:bravoo/core/app/payload/login_payload.dart';
import 'package:bravoo/core/app/payload/signup_payload.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class AuthDataSource {
  Future<AuthResponse> login(LoginPayload loginPayload);
  Future<AuthResponse> signup(SignUpPayload signUpPayload);
  Future<void> forgotPassword(ForgotPasswordPayload forgotPasswordPayload);
  Future<void> google();
}

class AuthDataSourceImpl implements AuthDataSource {
  final SupabaseClient _supabase = Supabase.instance.client;
  final GoogleSignIn? googleSignIn;
  AuthDataSourceImpl({this.googleSignIn});

  @override
  Future<void> forgotPassword(
    ForgotPasswordPayload forgotPasswordPayload,
  ) async {
    await _supabase.auth.resetPasswordForEmail(forgotPasswordPayload.email);
  }

  @override
  Future<AuthResponse> signup(SignUpPayload signUpPayload) async {
    return await _supabase.auth.signUp(
      password: signUpPayload.password,
      email: signUpPayload.email,
    );
  }

  @override
  Future<AuthResponse> login(LoginPayload loginPayload) async {
    return await _supabase.auth.signInWithPassword(
      password: loginPayload.password,
      email: loginPayload.email,
    );
  }

  @override
  Future<void> google() async {
    final googleUser = await googleSignIn?.authenticate();
    final String? idToken = googleUser?.authentication.idToken;
    if (idToken == null) return;
    await _supabase.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
    );
  }
}
