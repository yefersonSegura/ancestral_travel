
part of 'values.dart';

Future<String> encodeJsonInBackground(Map<String, dynamic> data) async {
    return await compute<Map<String, dynamic>, String>(_encodeJson, data);
  }

  String _encodeJson(dynamic data) {
    return json.encode(data);
  }