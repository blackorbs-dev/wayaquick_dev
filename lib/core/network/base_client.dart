// ignore_for_file: constant_identifier_names

import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/helpers/simple_log_printer.dart';
import 'package:wayaquick/core/network/app_exception.dart';

//comment out line 15 & 16 and uncomment line 18 and 19 to switch to production
/* const String _stagingUrl = "https://services.staging.wayapay.ng";
String get url => _stagingUrl; */

const String _wayabankStagingUrl = "https://services.staging.wayapay.ng";
String get url => _wayabankStagingUrl;
//https://services.wayapay.ng - for production link
//
// const String baseWayaposUrl = 'https://services.staging.wayapos.ng';
// String get wayaposUrl => baseWayaposUrl;


// const String _productionUrl = "https://services.wayapay.ng";
// String get url => _productionUrl;

class BaseClient {
  static const int TIME_OUT_DURATION = 180;
  final introdata = GetStorage();

  static bool isTokenExpired(String token) {
    DateTime expirationDate = JwtDecoder.getExpirationDate(token);
    bool hasExpired = JwtDecoder.isExpired(token);

    print('token expired is $hasExpired and expiry date is $expirationDate ');
    return hasExpired;
  }

  Map<String, String> headers = {
    "Content-Type": "application/json",
    'CLIENT-ID': 'WAYAQUICK',
    'CLIENT-TYPE': 'CORPORATE'
  };

  //GET
  Future<dynamic> get(String baseUrl, String api, {bool use2 = false}) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);

    if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': token,
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
    }
    try {
      if (kDebugMode) {
        getLogger().d(''' URL:: $uri,
         header:: ${json.encode(headers)}''');
      }

      var response = await http.get(uri, headers: headers).timeout(const Duration(seconds: TIME_OUT_DURATION));

      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

  Future<dynamic> get2(String baseUrl, String api, {bool use2 = false}) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);

    if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': token,
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
    }
    try {
      if (kDebugMode) {
        getLogger().d(''' URL:: $uri,
         header:: ${json.encode(headers)}''');
      }
      var response = await http.get(uri, headers: headers).timeout(const Duration(seconds: TIME_OUT_DURATION));

      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.bodyBytes;
      } else {
        return _processResponse(response);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

  Future<dynamic> get3(String baseUrl, String api, {bool use2 = false}) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);

    if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': token,
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
    }
    try {
      var response = await http.get(uri, headers: headers);

      interceptResponse(response);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.body;
      } else {
        return _processResponse(response);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('Apologies, an error occurred, please retry again', uri.toString());
    }
  }

  Future<dynamic> loginPost(
    String baseUrl,
    String api,
    dynamic payloadObj, {
    String? securePin,
    bool noToken = false,
    bool isBytes = false,
    bool isFormData = false,
    bool isUrlEncoded = false,
    Encoding? encoding,
    Map<String, String>? customHeader,
  }) async {
    // var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);
    var payload = isFormData ? payloadObj : json.encode(payloadObj);
    var header = headers;

    // header['authorization'] = noToken ? '' : token;
    if (securePin != null) header['pin'] = securePin;

    try {
      var response = await http.post(
        uri,
        body: isUrlEncoded ? payloadObj : payload,
        headers: customHeader ?? header,
        encoding: encoding,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        try {
          String responseBody = response.body.trim();
          print("Response Body: $responseBody");

          dynamic decodedResponse;

          // Check if response contains glued JSON objects (two concatenated JSON objects)
          if (RegExp(r'^\{.+\}\{.+\}$').hasMatch(responseBody)) {
            print("Detected glued JSON objects");

            // Extract the first JSON object (before the second one starts)
            int firstJsonEnd = responseBody.indexOf('}') + 1;
            String firstJsonString = responseBody.substring(0, firstJsonEnd);
            print("Extracted First JSON: $firstJsonString");

            // Decode the first JSON object
            decodedResponse = jsonDecode(firstJsonString);
          }
          // Check if response is a JSON Array
          else if (responseBody.startsWith("[") && responseBody.endsWith("]")) {
            decodedResponse = jsonDecode(responseBody) as List;
          }
          // Check if response is a JSON Object
          else if (responseBody.startsWith("{") && responseBody.endsWith("}")) {
            decodedResponse = jsonDecode(responseBody) as Map<String, dynamic>;
          }
          // Handle other cases (multiple concatenated JSON objects)
          else {
            final regex = RegExp(r'}\s*{');
            List<String> jsonParts = responseBody.split(regex);

            print("Detected multiple JSON segments: ${jsonParts.length}");

            List<Map<String, dynamic>> processedJsonList = [];

            for (var part in jsonParts) {
              try {
                if (!part.startsWith('{')) part = '{$part';
                if (!part.endsWith('}')) part = '$part}';

                print("Trying to decode part: $part");

                final parsed = jsonDecode(part) as Map<String, dynamic>;
                processedJsonList.add(parsed);
              } catch (e) {
                print("Error decoding segment: $e");
                rethrow; // Rethrow to trigger outer catch and show error
              }
            }

            decodedResponse = processedJsonList;
          }

          // Process and check for userId + BVN validation
          if (decodedResponse is List) {
            for (var jsonData in decodedResponse) {
              if (jsonData.containsKey("userId") &&
                  jsonData["message"]?.toString().contains("BVN validation required") == true) {
                return jsonData;
              }
            }
            return decodedResponse;
          }

          return decodedResponse;
        } catch (e) {
          print("Error decoding response: $e");
          throw FetchDataException('Invalid JSON format: $e', uri.toString());
        }
      } else {
        _processResponse(response);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('Apologies, an error occurred, please retry again', uri.toString());
    }
  }

  //POST
  Future<dynamic> post(
    String baseUrl,
    String api,
    dynamic payloadObj, {
    String? securePin,
    List<File>? files,
    bool noToken = false,
  }) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);
    var payload = json.encode(payloadObj);

    // if (token != null) {
    //   headers = {
    //     "Content-Type": "application/json",
    //     'authorization': token,
    //     'CLIENT-ID': 'WAYAQUICK',
    //     'CLIENT-TYPE': 'CORPORATE'
    //   };
    //   if (securePin != null) {
    //     headers = {
    //       "Content-Type": "application/json",
    //       'authorization': token,
    //       'pin': securePin,
    //       'CLIENT-ID': 'WAYAQUICK',
    //       'CLIENT-TYPE': 'CORPORATE'
    //     };
    //   }
    // }
    if (noToken) {
      headers = {"Content-Type": "application/json", 'CLIENT-ID': 'WAYAQUICK', 'CLIENT-TYPE': 'CORPORATE'};
    } else if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': token,
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
      if (securePin != null) {
        headers = {
          "Content-Type": "application/json",
          'authorization': token,
          'pin': securePin,
          'CLIENT-ID': 'WAYAQUICK',
          'CLIENT-TYPE': 'CORPORATE'
        };
      }
    }
    try {
      if (kDebugMode) {
        getLogger().d(''' URL:: $uri,
        print:: ${json.encode(headers)},
         body:: ${json.encode(payloadObj)}''');
      }
      var response = await http.post(uri, body: payload, headers: headers);
      print('doneeee');

      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }
      return _processResponse(response);
    } on SocketException {
      throw const SocketException(
        'No Internet connection',
      );
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

  Future<dynamic> post3(String baseUrl, String api, dynamic payloadObj, {String? securePin}) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);
    var payload = json.encode(payloadObj);

    if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': token,
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
      if (securePin != null) {
        headers = {
          "Content-Type": "application/json",
          'authorization': token,
          'pin': securePin,
          'CLIENT-ID': 'WAYAQUICK',
          'CLIENT-TYPE': 'CORPORATE'
        };
      }
    }
    try {
      if (kDebugMode) {
        getLogger().d(''' URL:: $uri,
        print:: ${json.encode(headers)},
         body:: ${json.encode(payloadObj)}''');
      }
      var response =
          await http.post(uri, body: payload, headers: headers).timeout(const Duration(seconds: TIME_OUT_DURATION));

      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.bodyBytes;
      } else {
        return _processResponse(response);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

  Future<dynamic> post2(
    String baseUrl,
    String api,
    dynamic payload,
  ) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);
    //var payload = json.encode(payloadObj);
    Map<String, String> header = {};

    if (token != null) {
      header = {'authorization': token, 'CLIENT-ID': 'WAYAQUICK', 'CLIENT-TYPE': 'CORPORATE'};
    }
    try {
      if (kDebugMode) {
        getLogger().d(''' URL:: $uri,
         body:: ${json.encode(payload)}''');
      }
      var response =
          await http.post(uri, body: payload, headers: header).timeout(const Duration(seconds: TIME_OUT_DURATION));

      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }

      //   print('''response code:: ${response.statusCode},
      //   response body:: ${response.body}
      // ''');
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

  //POST
  Future<dynamic> patch(String baseUrl, String api, dynamic payloadObj, {String? securePin, List<File>? files}) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);
    var payload = json.encode(payloadObj);

    if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': token,
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
      if (securePin != null) {
        headers = {
          "Content-Type": "application/json",
          'authorization': token,
          'pin': securePin,
          'CLIENT-ID': 'WAYAQUICK',
          'CLIENT-TYPE': 'CORPORATE'
        };
      }
    }
    try {
      if (kDebugMode) {
        getLogger().d(''' URL:: $uri,
        print:: ${json.encode(headers)},
         body:: ${json.encode(payloadObj)}''');
      }
      var response = await http.patch(uri, body: payload, headers: headers);
      print('doneeee');

      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }
      return _processResponse(response);
    } on SocketException {
      throw const SocketException(
        'No Internet connection',
      );
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

//put
  Future<dynamic> put(
    String baseUrl,
    String api,
    dynamic payloadObj,
  ) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);
    var payload = json.encode(payloadObj);

    if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': token,
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
    }
    try {
      if (kDebugMode) {
        getLogger().d(''' URL:: $uri,
         header:: ${json.encode(headers)}''');
      }

      var response =
          await http.put(uri, body: payload, headers: headers).timeout(const Duration(seconds: TIME_OUT_DURATION));
      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }
      //   print('''response code:: ${response.statusCode},
      //   response body:: ${response.body}
      // ''');
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

  //DELETE
  Future<dynamic> delete(
    String baseUrl,
    String api,
    dynamic payloadObj,
  ) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);
    var payload = json.encode(payloadObj);

    if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': token,
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
    }
    try {
      if (kDebugMode) {
        getLogger().d(''' URL:: $uri,
         header:: ${json.encode(headers)}''');
      }

      var response =
          await http.delete(uri, body: payload, headers: headers).timeout(const Duration(seconds: TIME_OUT_DURATION));
      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }
      //   print('''response code:: ${response.statusCode},
      //   response body:: ${response.body}
      // ''');
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

  Future<dynamic> post4(
    String baseUrl,
    String service,
    String endpoint,
    dynamic payloadObj,
  ) async {
    var token = await LocalStorage.getToken();
    var uri = Uri.parse(baseUrl + service + endpoint);
    var payload = json.encode(payloadObj);

    if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': token,
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
    }

    try {
      if (kDebugMode) {
        // print(token);
        print('''endpoint called is :: $uri,
         header:: ${json.encode(headers)},
          body:: $payload,         
         ''');
      }

      var response =
          await http.post(uri, body: payload, headers: headers).timeout(const Duration(seconds: TIME_OUT_DURATION));

      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

  Future<dynamic> put2(
    String baseUrl,
    String api,
    dynamic payloadObj,
  ) async {
    var token = introdata.read('token');
    var uri = Uri.parse(baseUrl + api);
    var payload = json.encode(payloadObj);

    if (token != null) {
      headers = {
        "Content-Type": "application/json",
        'authorization': '$token',
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE'
      };
    }
    try {
      if (kDebugMode) {
        getLogger().d(''' URL:: $uri,
         body:: ${json.encode(payloadObj)}''');
      }

      var response =
          await http.put(uri, body: payload, headers: headers).timeout(const Duration(seconds: TIME_OUT_DURATION));
      if (kDebugMode) {
        getLogger().d('''URL:: $uri,
        Received Response status code is : ${response.statusCode}, 
        response body ::  ${response.body} ''');
      }
      //   print('''response code:: ${response.statusCode},
      //   response body:: ${response.body}
      // ''');
      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException('API not responded in time', uri.toString());
    }
  }

  //DELETE
  //OTHER

  static interceptResponse(http.Response response) async {
    if (kDebugMode) {
      developer.log(response.request.toString());
      developer.log('''Response - ${response.statusCode}
          ${response.request!.url}''');
      developer.log(response.body.toString());
    }
  }

  dynamic _processResponse(http.Response response) {
    interceptResponse(response);
    switch (response.statusCode) {
      case 200:
        var responseJson = json.decode(utf8.decode(response.bodyBytes));
        return responseJson;
      //break;
      case 201:
        var responseJson = json.decode(utf8.decode(response.bodyBytes));
        return responseJson;
      // break;
      case 400:
        var responseJson = json.decode(utf8.decode(response.bodyBytes));
        throw BadRequestException(responseJson['message'] ?? 'An error occured',
            responseJson['data'] == null ? response.request!.url.toString() : responseJson['data'].toString());
      case 401:
        var responseJson = json.decode(utf8.decode(response.bodyBytes));
        throw BadRequestException(responseJson['message'], response.request!.url.toString());
      case 403:
        var responseJson = json.decode(utf8.decode(response.bodyBytes));
        throw UnAuthorizedException(responseJson['message'], response.request!.url.toString());
      case 404:
        var responseJson = json.decode(utf8.decode(response.bodyBytes));
        throw BadRequestException(responseJson['error'] ?? 'An error occurred', response.request!.url.toString());
      case 422:
        var responseJson = json.decode(utf8.decode(response.bodyBytes));
        throw BadRequestException(responseJson['message'] ?? 'An error occurred', response.request!.url.toString());
      case 503:
        var responseJson = json.decode(utf8.decode(response.bodyBytes));
        throw BadRequestException(responseJson['error'] ?? 'An error occurred', response.request!.url.toString());
      case 500:
      default:
        var responseJson = json.decode(utf8.decode(response.bodyBytes));
        throw FetchDataException(responseJson['message'] ?? 'An error occurred', response.request!.url.toString());
    }
  }

//   dynamic _processResponse(http.Response response) {
//   interceptResponse(response);

//   // Decode body only if it exists
//   String body = utf8.decode(response.bodyBytes).trim();
//   dynamic responseJson;
//   if (body.isNotEmpty) {
//     try {
//       responseJson = json.decode(body);
//     } catch (e) {
//       responseJson = null; // fallback if JSON is invalid
//     }
//   }

//   switch (response.statusCode) {
//     case 200:
//     case 201:
//       return responseJson ?? {}; // return empty map if body is empty
//     case 400:
//       throw BadRequestException(responseJson?['message'] ?? 'An error occurred', response.request!.url.toString());
//     case 401:
//       throw UnAuthorizedException(responseJson?['message'] ?? 'Unauthorized', response.request!.url.toString());
//     case 403:
//       throw UnAuthorizedException(responseJson?['message'] ?? 'Forbidden', response.request!.url.toString());
//     case 404:
//       throw BadRequestException(responseJson?['error'] ?? 'Not found', response.request!.url.toString());
//     case 422:
//       throw BadRequestException(responseJson?['message'] ?? 'Unprocessable entity', response.request!.url.toString());
//     case 503:
//       throw BadRequestException(responseJson?['error'] ?? 'Service unavailable', response.request!.url.toString());
//     case 500:
//     default:
//       throw FetchDataException(responseJson?['message'] ?? 'Server error', response.request!.url.toString());
//   }
// }

}
