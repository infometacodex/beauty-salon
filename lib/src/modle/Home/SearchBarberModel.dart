
import 'dart:convert';

List<SearchBarberModel> searchBarberModelFromJson(String str) => List<SearchBarberModel>.from(json.decode(str).map((x) => SearchBarberModel.fromJson(x)));

String searchBarberModelToJson(List<SearchBarberModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SearchBarberModel {
  SearchBarberModel({
    this.storeId,
    this.storeName,
    this.storeNameEn,
    this.mainFe2AIdFk,
    this.mainImage,
    this.address,
    this.addressEn,
    this.phone,
    this.status,
  });

  String storeId;
  String storeName;
  String storeNameEn;
  String mainFe2AIdFk;
  String mainImage;
  String address;
  String addressEn;
  String phone;
  String status;

  factory SearchBarberModel.fromJson(Map<String, dynamic> json) => SearchBarberModel(
    storeId: json["store_id"] == null ? null : json["store_id"],
    storeName: json["store_name"] == null ? null : json["store_name"],
    storeNameEn: json["store_name_en"] == null ? null : json["store_name_en"],
    mainFe2AIdFk: json["main_fe2a_id_fk"] == null ? null : json["main_fe2a_id_fk"],
    mainImage: json["main_image"] == null ? null : json["main_image"],
    address: json["address"] == null ? null : json["address"],
    addressEn: json["address_en"] == null ? null : json["address_en"],
    phone: json["phone"] == null ? null : json["phone"],
    status: json["status"] == null ? null : json["status"],
  );

  Map<String, dynamic> toJson() => {
    "store_id": storeId == null ? null : storeId,
    "store_name": storeName == null ? null : storeName,
    "store_name_en": storeNameEn == null ? null : storeNameEn,
    "main_fe2a_id_fk": mainFe2AIdFk == null ? null : mainFe2AIdFk,
    "main_image": mainImage == null ? null : mainImage,
    "address": address == null ? null : address,
    "address_en": addressEn == null ? null : addressEn,
    "phone": phone == null ? null : phone,
    "status": status == null ? null : status,
  };
}
