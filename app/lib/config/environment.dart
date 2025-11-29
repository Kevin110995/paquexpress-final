import 'package:flutter/foundation.dart' show kIsWeb;

class Environment {
  // CAMBIA ESTO POR TU IP REAL
  static const String serverIp = '192.168.1.XX'; 

  static String getBaseUrl() {
    if (kIsWeb) {
      return 'http://127.0.0.1:8000';
    } else {
      return 'http://$serverIp:8000';
    }
  }
}