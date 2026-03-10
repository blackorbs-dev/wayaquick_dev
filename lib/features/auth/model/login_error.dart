import 'dart:convert';
/// code : -1
/// message : "Bad credentials You have 10 chances to enter a correct Password before your account is locked. If you have forgotten your Password? Kindly reset your Password."
/// status : false

LoginError loginErrorFromJson(String str) => LoginError.fromJson(json.decode(str));
String loginErrorToJson(LoginError data) => json.encode(data.toJson());
class LoginError {
  LoginError({
      num? code, 
      String? message, 
      bool? status,}){
    _code = code;
    _message = message;
    _status = status;
}

  LoginError.fromJson(dynamic json) {
    _code = json['code'];
    _message = json['message'];
    _status = json['status'];
  }
  num? _code;
  String? _message;
  bool? _status;
LoginError copyWith({  num? code,
  String? message,
  bool? status,
}) => LoginError(  code: code ?? _code,
  message: message ?? _message,
  status: status ?? _status,
);
  num? get code => _code;
  String? get message => _message;
  bool? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = _code;
    map['message'] = _message;
    map['status'] = _status;
    return map;
  }

}