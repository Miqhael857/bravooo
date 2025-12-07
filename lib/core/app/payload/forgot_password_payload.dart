import 'package:bravoo/core/app/base_response.dart';

class ForgotPasswordPayload implements BaseResponse {
  final String email;

  ForgotPasswordPayload({required this.email});
}
