
import 'dart:convert';
import 'package:beauty_salon/src/modle/Home/AllBarbersModel.dart';

AllOffersModel allOffersModelFromJson(String str) => AllOffersModel.fromJson(json.decode(str));

String allOffersModelToJson(AllOffersModel data) => json.encode(data.toJson());

class AllOffersModel {
  AllOffersModel({
    this.offers,
  });

  List<Offer>? offers;

  factory AllOffersModel.fromJson(Map<String, dynamic> json) => AllOffersModel(
    offers: json["offers"] == null ? [] : List<Offer>.from(json["offers"].map((x) => Offer.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "offers": offers == null ? null : List<dynamic>.from(offers!.map((x) => x.toJson())),
  };
}

class Offer {
  Offer({
    this.offerId,
    this.storeIdFk,
    this.offerDate,
    this.offerName,
    this.offerNameEn,
    this.fromDate,
    this.toDate,
    this.offerPrice,
    this.offerImg,
    this.offerDetails,
    this.active,
    this.storeId,
    this.storeName,
    this.storeNameEn,
    this.mainFe2AIdFk,
    this.mainImage,
    this.address,
    this.addressEn,
    this.latitude,
    this.longtitude,
    this.phone,
    this.status,
    this.storesDays,
    this.storesServices,
    this.storesImages,
    this.rating,
  });

  String? offerId;
  String? storeIdFk;
  String? offerDate;
  String? offerName;
  String? offerNameEn;
  String? fromDate;
  String? toDate;
  String? offerPrice;
  String? offerImg;
  String? offerDetails;
  String? active;
  String? storeId;
  String? storeName;
  String? storeNameEn;
  String? mainFe2AIdFk;
  String? mainImage;
  String? address;
  String? addressEn;
  String? latitude;
  String? longtitude;
  String? phone;
  String? status;
  List<StoresDay>? storesDays;
  List<StoresService>? storesServices;
  List<StoresImage>? storesImages;
  dynamic rating;

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
    offerId: json["offer_id"]?.toString(),
    storeIdFk: json["store_id_fk"]?.toString(),
    offerDate: json["offer_date"]?.toString(),
    offerName: json["offer_name"]?.toString(),
    offerNameEn: json["offer_name_en"]?.toString(),
    fromDate: json["from_date"]?.toString(),
    toDate: json["to_date"]?.toString(),
    offerPrice: json["offer_price"]?.toString(),
    offerImg: json["offer_img"]?.toString(),
    offerDetails: json["offer_details"]?.toString(),
    active: json["active"]?.toString(),
    storeId: json["store_id"]?.toString(),
    storeName: json["store_name"]?.toString(),
    storeNameEn: json["store_name_en"]?.toString(),
    mainFe2AIdFk: json["main_fe2a_id_fk"]?.toString(),
    mainImage: json["main_image"]?.toString(),
    address: json["address"]?.toString(),
    addressEn: json["address_en"]?.toString(),
    latitude: json["latitude"]?.toString(),
    longtitude: json["longtitude"]?.toString(),
    phone: json["phone"]?.toString(),
    status: json["status"]?.toString(),
    storesDays: json["stores_days"] == null ? [] : List<StoresDay>.from(json["stores_days"].map((x) => StoresDay.fromJson(x))),
    storesServices: json["stores_services"] == null ? [] : List<StoresService>.from(json["stores_services"].map((x) => StoresService.fromJson(x))),
    storesImages: json["stores_images"] == null ? [] : List<StoresImage>.from(json["stores_images"].map((x) => StoresImage.fromJson(x))),
    rating: json["rating"],
  );

  Map<String, dynamic> toJson() => {
    "offer_id": offerId,
    "store_id_fk": storeIdFk,
    "offer_date": offerDate,
    "offer_name": offerName,
    "offer_name_en": offerNameEn,
    "from_date": fromDate,
    "to_date": toDate,
    "offer_price": offerPrice,
    "offer_img": offerImg,
    "offer_details": offerDetails,
    "active": active,
    "store_id": storeId,
    "store_name": storeName,
    "store_name_en": storeNameEn,
    "main_fe2a_id_fk": mainFe2AIdFk,
    "main_image": mainImage,
    "address": address,
    "address_en": addressEn,
    "latitude": latitude,
    "longtitude": longtitude,
    "phone": phone,
    "status": status,
    "stores_days": storesDays == null ? null : List<dynamic>.from(storesDays!.map((x) => x.toJson())),
    "stores_services": storesServices == null ? null : List<dynamic>.from(storesServices!.map((x) => x.toJson())),
    "stores_images": storesImages == null ? null : List<dynamic>.from(storesImages!.map((x) => x.toJson())),
    "rating": rating,
  };
}

class StoresDay {
  StoresDay({
    this.id,
    this.storeIdFk,
    this.dayN,
    this.dayNEn,
    this.fromT,
    this.toT,
  });

  String? id;
  String? storeIdFk;
  String? dayN;
  dynamic dayNEn;
  String? fromT;
  String? toT;

  factory StoresDay.fromJson(Map<String, dynamic> json) => StoresDay(
    id: json["id"]?.toString(),
    storeIdFk: json["store_id_fk"]?.toString(),
    dayN: json["day_n"]?.toString(),
    dayNEn: json["day_n_en"],
    fromT: json["from_t"]?.toString(),
    toT: json["to_t"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "store_id_fk": storeIdFk,
    "day_n": dayN,
    "day_n_en": dayNEn,
    "from_t": fromT,
    "to_t": toT,
  };
}

class StoresImage {
  StoresImage({
    this.imageId,
    this.storeIdFk,
    this.imageName,
  });

  String? imageId;
  String? storeIdFk;
  String? imageName;

  factory StoresImage.fromJson(Map<String, dynamic> json) => StoresImage(
    imageId: json["image_id"]?.toString(),
    storeIdFk: json["store_id_fk"]?.toString(),
    imageName: json["image_name"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "image_id": imageId,
    "store_id_fk": storeIdFk,
    "image_name": imageName,
  };
}
