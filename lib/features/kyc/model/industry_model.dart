import 'dart:convert';


class IndustryModel {
  int? id;
  String? name;

  IndustryModel({
    this.id,
    this.name,
  });

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
    if (id != null) {
      result.addAll({'id': id});
    }
    if (name != null) {
      result.addAll({'name': name});
    }
    return result;
  }

  factory IndustryModel.fromMap(Map<String, dynamic> map) {
    return IndustryModel(
      id: map['id'],
      name: map['name'],
    );
  }
  String toJson() => json.encode(toMap());
  factory IndustryModel.fromJson(String source) => IndustryModel.fromMap(json.decode(source));

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is IndustryModel &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;


}