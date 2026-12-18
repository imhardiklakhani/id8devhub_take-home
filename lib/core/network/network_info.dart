import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkInfo {
  final _source = Connectivity();
  bool _connected(List<ConnectivityResult> values) =>
      values.any((v) => v != ConnectivityResult.none);
  Future<bool> online() async => _connected(await _source.checkConnectivity());
  Stream<bool> get changes =>
      _source.onConnectivityChanged.map(_connected).distinct();
}
