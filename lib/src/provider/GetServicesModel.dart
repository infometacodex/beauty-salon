
class GetServicesModel {
  GetServicesModel({
    this.services,
  });

  List<Service>? services;

  factory GetServicesModel.fromJson(Map<String, dynamic> json) => GetServicesModel(
    services: json["services"] == null ? [] : List<Service>.from(json["services"].map((x) => Service.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "services": services == null ? null : List<dynamic>.from(services!.map((x) => x.toJson())),
  };
}

class Service {
  Service({
    this.fe2AId,
    this.fe2AName,
    this.fe2ANameEn,
    this.fe2AType,
    this.fe2AImage,
    this.fromId,
    this.isSelected = false,
  });

  String? fe2AId;
  String? fe2AName;
  String? fe2ANameEn;
  String? fe2AType;
  String? fe2AImage;
  String? fromId;
  bool isSelected;

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    fe2AId: json["fe2a_id"]?.toString(),
    fe2AName: json["fe2a_name"]?.toString(),
    fe2ANameEn: json["fe2a_name_en"]?.toString(),
    fe2AType: json["fe2a_type"]?.toString(),
    fe2AImage: json["fe2a_image"]?.toString(),
    fromId: json["from_id"]?.toString(),
    isSelected: json["isSelected"] ?? false,
  );

  Map<String, dynamic> toJson() => {
    "fe2a_id": fe2AId,
    "fe2a_name": fe2AName,
    "fe2a_name_en": fe2ANameEn,
    "fe2a_type": fe2AType,
    "fe2a_image": fe2AImage,
    "from_id": fromId,
    "isSelected": isSelected,
  };
}
