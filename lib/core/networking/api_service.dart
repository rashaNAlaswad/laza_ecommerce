import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../../features/signup/data/models/signup_request_body.dart';
import '../../features/signup/data/models/signup_response.dart';
import 'api_urls.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiUrls.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(ApiUrls.register)
  Future<SignupResponse> signup(@Body() SignupRequestBody signupRequestBody);
}
