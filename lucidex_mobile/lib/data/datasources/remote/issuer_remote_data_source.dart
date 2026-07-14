import 'package:lucidex_mobile/core/error/exceptions.dart';
import 'package:lucidex_mobile/data/mappers/issuer/issuer_mapper.dart';
import 'package:lucidex_mobile/data/services/issuer_service.dart';
import 'package:lucidex_mobile/domain/entities/issuer_registration_entity.dart';
import 'package:dio/dio.dart';

class IssuerRemoteDataSource {
  final IssuerService _issuerService;
  final bool useMock;
  final _registeredIssuers = <String, IssuerRegistrationEntity>{};

  IssuerRemoteDataSource(
    this._issuerService, {
    this.useMock = true,
  });

  Future<void> registerIssuer(IssuerRegistrationEntity entity) async {
    if (useMock) {
      if (_registeredIssuers.containsKey(entity.taxCode)) {
        throw ServerException("Tax code has already been registered.");
      }
      _registeredIssuers[entity.taxCode] = entity;
      return;
    }

    try {
      final model = IssuerMapper.toModel(entity);
      await _issuerService.registerIssuer(model);
    } on DioException catch (e) {
      throw ServerException(_extractErrorMessage(e));
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }

  String _extractErrorMessage(DioException e) {
    final data = e.response?.data;

    if (data is Map<String, dynamic>) {
      final detail = data['detail'];
      if (detail is List && detail.isNotEmpty) {
        final firstError = detail.first;
        if (firstError is Map<String, dynamic>) {
          return firstError['msg'] as String? ?? 'Invalid request data';
        }
        return detail.toString();
      }
      if (detail is String) return detail;
      final error = data['error'];
      if (error is Map<String, dynamic>) {
        return error['message'] as String? ??
            error['msg'] as String? ??
            'An unexpected error occurred';
      }
      if (data['message'] is String) return data['message'];
      if (data['msg'] is String) return data['msg'];
    }
    return e.message ?? 'An unexpected error occurred';
  }
}
