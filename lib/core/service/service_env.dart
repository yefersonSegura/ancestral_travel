

import 'package:tavel_agency_landing/core/constants/config.dart';

class ServiceEnvironment {
  static String read(String tag) {
    return ConfigEnvironmet.config[tag] ?? "";
  }
}
