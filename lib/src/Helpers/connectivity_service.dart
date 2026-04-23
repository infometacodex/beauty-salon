import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:data_connection_checker/data_connection_checker.dart';

class ConnectivityService {
  // Create our public controller
  StreamController<ConnectivityStatus> connectionStatusController =
      StreamController<ConnectivityStatus>.broadcast();

  ConnectivityService() {
    // Subscribe to the connectivity Changed Stream
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) {
      if (results.isNotEmpty) {
        connectionStatusController.add(_getStatusFromResult(results.first));
      }
    });
  }

  // Convert from the third part enum to our own enum
  ConnectivityStatus _getStatusFromResult(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.mobile:
        print("ConnectivityStatus Cellular");
        return ConnectivityStatus.Cellular;
      case ConnectivityResult.wifi:
        print("ConnectivityStatus WiFi");
        return ConnectivityStatus.WiFi;
      case ConnectivityResult.none:
        print("ConnectivityStatus Offline");
        return ConnectivityStatus.Offline;
      default:
        print("ConnectivityStatus Offline");
        return ConnectivityStatus.Offline;
    }
  }
}

enum ConnectivityStatus { WiFi, Cellular, Offline }
