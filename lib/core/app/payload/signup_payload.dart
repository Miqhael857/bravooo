import 'package:bravoo/core/app/base_response.dart';

class SignUpPayload implements BaseResponse {
   final String email;
  final String password;

  SignUpPayload({required this.email, required this.password});
}
