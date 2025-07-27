import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkValidator {
  final Connectivity connectivity;

  static NetworkValidator? instance;

  NetworkValidator({required this.connectivity});

  Future<void> validateNetworkReachability() async {
    final isReachable = await isNetworkReachable();
    if (!isReachable) {
      throw NoNetworkException();
    }
  }

  Future<bool> isNetworkReachable() async {
    final result = await connectivity.checkConnectivity();
    return isNetworkAvailable(result);
  }
}

bool isNetworkAvailable(List<ConnectivityResult> result) {
  return [
    ConnectivityResult.mobile,
    ConnectivityResult.wifi,
    ConnectivityResult.ethernet,
    // ConnectivityResult.bluetooth,
    // ConnectivityResult.vpn,
  ].any((item) => result.contains(item));
}

class NoNetworkException implements Exception {
  final String? message;

  NoNetworkException({this.message});
}

class APIFailedException implements Exception {
  final String? message;

  APIFailedException({this.message});
}
