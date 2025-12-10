import 'package:connectivity_plus/connectivity_plus.dart';

class InternetUtil {
  static void isInternetAvailable(Function completionHandler) {
    var connectionStatus = InternetUtil.checkNetworkStatus();
    connectionStatus.then((bool status) {
      completionHandler(status);
    });
  }

  static Future<bool> checkNetworkStatus() async {
    try {
      var connectionStatus = await (new Connectivity().checkConnectivity());
      if (connectionStatus == ConnectivityResult.none) {
        return false;
      } else {
        return true;
      }
    } on Exception catch (e) {
      print(e);
      return false;
    }
  }
}
