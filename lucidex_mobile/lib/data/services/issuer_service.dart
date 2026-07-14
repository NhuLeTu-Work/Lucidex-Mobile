import 'package:lucidex_mobile/data/models/issuer/issuer_registration_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'issuer_service.g.dart';

@RestApi()
abstract class IssuerService {
  factory IssuerService(Dio dio, {String baseUrl}) = _IssuerService;

  @POST('/api/v1/issuer/register')
  Future<HttpResponse<void>> registerIssuer(
    @Body() IssuerRegistrationModel body,
  );
}
