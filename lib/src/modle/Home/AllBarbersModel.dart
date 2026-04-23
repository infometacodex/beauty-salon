
class AllBarbersModel {
  AllBarbersModel({
    this.stores,
  });

  List<Store>? stores;

  factory AllBarbersModel.fromJson(Map<String, dynamic> json) => AllBarbersModel(
    stores: json["stores"] == null ? [] : List<Store>.from(json["stores"].map((x) => Store.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "stores": stores == null ? null : List<dynamic>.from(stores!.map((x) => x.toJson())),
  };
}

class Store {
  Store({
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
    this.fe2ATypeName,
    this.storesDays,
    this.storesServices,
    this.storesImages,
    this.rating,
  });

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
  String? fe2ATypeName;
  List<StoresDay>? storesDays;
  List<StoresService>? storesServices;
  List<StoresImage>? storesImages;
  dynamic rating;

  factory Store.fromJson(Map<String, dynamic> json) => Store(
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
    fe2ATypeName: json["fe2a_type_name"]?.toString(),
    storesDays: json["stores_days"] == null ? [] : List<StoresDay>.from(json["stores_days"].map((x) => StoresDay.fromJson(x))),
    storesServices: json["stores_services"] == null ? [] : List<StoresService>.from(json["stores_services"].map((x) => StoresService.fromJson(x))),
    storesImages: json["stores_images"] == null ? [] : List<StoresImage>.from(json["stores_images"].map((x) => StoresImage.fromJson(x))),
    rating: json["rating"],
  );

  Map<String, dynamic> toJson() => {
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
    "fe2a_type_name": fe2ATypeName,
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
  String? dayNEn;
  String? fromT;
  String? toT;

  factory StoresDay.fromJson(Map<String, dynamic> json) => StoresDay(
    id: json["id"]?.toString(),
    storeIdFk: json["store_id_fk"]?.toString(),
    dayN: json["day_n"]?.toString(),
    dayNEn: json["day_n_en"]?.toString(),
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

class StoresService {
  StoresService({
    this.id,
    this.storeIdFk,
    this.serviceIdFk,
    this.servicePrice,
    this.fe2AName,
    this.fe2ANameEn,
    this.fe2AImage,
    this.isSelected = false,
  });

  String? id;
  String? storeIdFk;
  String? serviceIdFk;
  String? servicePrice;
  String? fe2AName;
  String? fe2ANameEn;
  String? fe2AImage;
  bool isSelected;

  factory StoresService.fromJson(Map<String, dynamic> json) => StoresService(
    id: json["id"]?.toString(),
    storeIdFk: json["store_id_fk"]?.toString(),
    serviceIdFk: json["service_id_fk"]?.toString(),
    servicePrice: json["service_price"]?.toString(),
    fe2AName: json["fe2a_name"]?.toString(),
    fe2ANameEn: json["fe2a_name_en"]?.toString(),
    fe2AImage: json["fe2a_image"]?.toString(),
    isSelected: json["isSelected"] ?? false,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "store_id_fk": storeIdFk,
    "service_id_fk": serviceIdFk,
    "service_price": servicePrice,
    "fe2a_name": fe2AName,
    "fe2a_name_en": fe2ANameEn,
    "fe2a_image": fe2AImage,
    "isSelected": isSelected,
  };
}
