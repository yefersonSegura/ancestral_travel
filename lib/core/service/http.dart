import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:tavel_agency_landing/common/models/http.dart';
import 'package:tavel_agency_landing/common/values/values.dart';
import 'package:tavel_agency_landing/core/constants/enum_status_page.dart';
import 'package:tavel_agency_landing/core/error/exception.dart';
import 'dart:async';
import 'dart:io';

import 'package:tavel_agency_landing/core/service/service_env.dart';

class HttpService {
  Map<String, dynamic> data = {};
  List<Map<String, dynamic>> datas = [];
  String unencodedPath = "";
  String _urlBase = ServiceEnvironment.read('URL_BASE');
  late int _timeoutResponse = 60;
  late int _timeoutResponseInMinutes = 2;

  Future<ResponseDto> get({
    String? token,
    bool isActiveLog = false,
    EnumAuthenticationRequestType authorization =
        EnumAuthenticationRequestType.other,
  }) async {
    try {
      final headers = getMapHeader(authorization: authorization, token: token);
      final response = await http
          .get(Uri.parse(_urlBase + unencodedPath), headers: headers)
          .timeout(
            Duration(
              minutes: _timeoutResponseInMinutes,
              seconds: _timeoutResponse,
            ),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, Please try again!',
            ),
          );
      if (isActiveLog) {
        log(response.body.toString());
      }
      return _returnResponse(response);
    } on TimeoutException {
      throw TimeoutException('NO INTERNET');
    } on SocketException {
      throw FetchDataException('NO_INTERNET_CONNECTION');
    }
  }

  Future<Response> dowloadFile() async {
    try {
      final response = await http
          .get(Uri.parse(_urlBase + unencodedPath))
          .timeout(
            Duration(
              minutes: _timeoutResponseInMinutes,
              seconds: _timeoutResponse,
            ),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, Please try again!',
            ),
          );
      return response;
    } on TimeoutException {
      throw TimeoutException('NO INTERNET');
    } on SocketException {
      throw FetchDataException('NO_INTERNET_CONNECTION');
    }
  }

  Future<ResponseDto> post({
    String? token,
    bool isListBody = false,
    bool isEncode = true,
    EnumAuthenticationRequestType authorization =
        EnumAuthenticationRequestType.other,
  }) async {
    try {
      final headers = getMapHeader(authorization: authorization, token: token);
      final encode = !isEncode
          ? isListBody
                ? datas
                : data
          : await encodeJsonInBackground(
              data,
            ); //json.encode(isListBody ? datas : data);
      //log(json.encode(isListBody ? datas : data));
      final response = await http.post(
        Uri.parse(_urlBase + unencodedPath),
        body: encode,
        headers: headers,
      );

      log(response.body.toString());
      return _returnResponse(response);
    } on TimeoutException {
      throw TimeoutException('El tiempo de conexión se agoto');
    } on SocketException {
      throw FetchDataException('NO_INTERNET_CONNECTION');
    }
  }

  HttpService addPath(String url) {
    unencodedPath = url;
    return this;
  }

  HttpService addBaseApi(String url) {
    _urlBase = url;
    return this;
  }

  HttpService addMapBody(Map<String, dynamic> map) {
    data = map;
    return this;
  }

  HttpService addMapsBody(List<Map<String, dynamic>> map) {
    datas = map;
    return this;
  }

  HttpService addAtribute(String field, dynamic value) {
    data[field] = value;
    return this;
  }

  HttpService addTimeout({int minutes = 2, second = 60}) {
    _timeoutResponse = second;
    _timeoutResponseInMinutes = minutes;
    return this;
  }
}

//
ResponseDto _returnResponse(http.Response response) {
  switch (response.statusCode) {
    case 200:
      return ResponseDto<String>(
        body: response.body,
        isSuccessful: true,
        message: "OK",
        status: response.statusCode,
      );
    case 202:
      return ResponseDto<dynamic>(
        isSuccessful: false,
        message: "Faild",
        status: response.statusCode,
      );
    case 400:
      throw BadRequestException(response.body.toString());
    case 401:
      return ResponseDto<dynamic>(
        isSuccessful: false,
        message: "No tienes acceso para este tipo de petición",
        status: response.statusCode,
      );
    case 403:
      return ResponseDto(
        isSuccessful: false,
        message: "No tienes acceso para este tipo de petición",
        status: response.statusCode,
      );
    case 408:
      throw TimeoutException(response.body.toString());
    case 500:
      return ResponseDto(
        isSuccessful: false,
        message: "Internal Server Error",
        status: response.statusCode,
      );
    case 413:
      return ResponseDto(
        isSuccessful: false,
        message: "El archivo es demasiado grande para el servidor.",
        status: response.statusCode,
      );
    case 404:
      return ResponseDto(
        isSuccessful: false,
        message: "No existe el recurso solicitado  código  de error (404)",
        status: response.statusCode,
      );
    default:
      throw FetchDataException(
        'Error occurred while Communication with Server with StatusCode : ${response.statusCode}',
      );
  }
}

Map<String, String> getMapHeader({
  EnumAuthenticationRequestType authorization =
      EnumAuthenticationRequestType.other,
  String? token,
}) {
  Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  switch (authorization) {
    case EnumAuthenticationRequestType.getToken:
      headers["Content-Type"] = "application/x-www-form-urlencoded";
      break;
    case EnumAuthenticationRequestType.bearer:
      headers['Authorization'] = 'Bearer $token';
      break;
    case EnumAuthenticationRequestType.none:
      break;
    default:
      break;
  }
  return headers;
}
