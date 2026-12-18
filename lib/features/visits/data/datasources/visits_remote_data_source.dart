import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../models/visit_model.dart';

class VisitsRemoteDataSource {
  final Dio client;
  VisitsRemoteDataSource(this.client);
  Future<bool> send(VisitModel v) async {
    try {
      final result = await client.post<dynamic>(
        ApiEndpoints.posts,
        data: v.payload(),
      );
      return result.data is Map && result.data['id'] != null;
    } on DioException {
      return false;
    }
  }
}
