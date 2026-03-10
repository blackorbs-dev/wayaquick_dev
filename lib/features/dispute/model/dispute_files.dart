import 'dart:convert';
/// fileUrl : "https://s3.eu-west-3.amazonaws.com/waya-2.0-file-resources/others/1968/app1968_DIS_51ZEx16794073739919HkAo___Tue Mar 21 16:01:27 GMT 2023.png"
/// fileName : "files"
/// fileSize : 154955
/// userOwnerId : 1968

DisputeFiles disputeFilesFromJson(String str) => DisputeFiles.fromJson(json.decode(str));
String disputeFilesToJson(DisputeFiles data) => json.encode(data.toJson());
class DisputeFiles {
  DisputeFiles({
      String? fileUrl, 
      String? fileName, 
      num? fileSize, 
      num? userOwnerId,}){
    _fileUrl = fileUrl;
    _fileName = fileName;
    _fileSize = fileSize;
    _userOwnerId = userOwnerId;
}

  DisputeFiles.fromJson(dynamic json) {
    _fileUrl = json['fileUrl'];
    _fileName = json['fileName'];
    _fileSize = json['fileSize'];
    _userOwnerId = json['userOwnerId'];
  }
  String? _fileUrl;
  String? _fileName;
  num? _fileSize;
  num? _userOwnerId;
DisputeFiles copyWith({  String? fileUrl,
  String? fileName,
  num? fileSize,
  num? userOwnerId,
}) => DisputeFiles(  fileUrl: fileUrl ?? _fileUrl,
  fileName: fileName ?? _fileName,
  fileSize: fileSize ?? _fileSize,
  userOwnerId: userOwnerId ?? _userOwnerId,
);
  String? get fileUrl => _fileUrl;
  String? get fileName => _fileName;
  num? get fileSize => _fileSize;
  num? get userOwnerId => _userOwnerId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['fileUrl'] = _fileUrl;
    map['fileName'] = _fileName;
    map['fileSize'] = _fileSize;
    map['userOwnerId'] = _userOwnerId;
    return map;
  }

  static List<DisputeFiles> fromJsonList(List? list) {
    if(list == null) return [];
    if (list.isEmpty) return [];
    return list.map((item) => DisputeFiles.fromJson(item)).toList();
  }
}