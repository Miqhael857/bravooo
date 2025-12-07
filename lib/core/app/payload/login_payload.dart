import 'package:bravoo/core/app/base_response.dart';

class LoginPayload implements BaseResponse {
  final String email;
  final String password;

  LoginPayload({required this.email, required this.password});
}
