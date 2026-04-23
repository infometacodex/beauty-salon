
class AboutModle {
  AboutModle({
    this.appInfo,
  });

  AppInfo? appInfo;

  factory AboutModle.fromJson(Map<String, dynamic> json) => AboutModle(
    appInfo: json["app_info"] == null ? null : AppInfo.fromJson(json["app_info"]),
  );

  Map<String, dynamic> toJson() => {
    "app_info": appInfo?.toJson(),
  };
}

class AppInfo {
  AppInfo({
    this.nameweb,
    this.abbreviationName,
    this.slogan,
    this.aboutApp,
    this.website,
    this.email,
    this.address,
    this.telepon,
    this.mobile,
    this.fax,
    this.logo,
    this.facebook,
    this.twitter,
    this.instagram,
    this.googleMap,
  });

  String? nameweb;
  String? abbreviationName;
  String? slogan;
  dynamic aboutApp;
  String? website;
  String? email;
  dynamic address;
  String? telepon;
  String? mobile;
  String? fax;
  String? logo;
  String? facebook;
  String? twitter;
  String? instagram;
  String? googleMap;

  factory AppInfo.fromJson(Map<String, dynamic> json) => AppInfo(
    nameweb: json["nameweb"] == null ? null : json["nameweb"],
    abbreviationName: json["abbreviation_name"] == null ? null : json["abbreviation_name"],
    slogan: json["slogan"] == null ? null : json["slogan"],
    aboutApp: json["about_app"] == null ? null : json["about_app"],
    website: json["website"] == null ? null : json["website"],
    email: json["email"] == null ? null : json["email"],
    address: json["address"] == null ? null : json["address"],
    telepon: json["telepon"] == null ? null : json["telepon"],
    mobile: json["mobile"] == null ? null : json["mobile"],
    fax: json["fax"] == null ? null : json["fax"],
    logo: json["logo"] == null ? null : json["logo"],
    facebook: json["facebook"] == null ? null : json["facebook"],
    twitter: json["twitter"] == null ? null : json["twitter"],
    instagram: json["instagram"] == null ? null : json["instagram"],
    googleMap: json["google_map"] == null ? null : json["google_map"],
  );

  Map<String, dynamic> toJson() => {
    "nameweb": nameweb,
    "abbreviation_name": abbreviationName,
    "slogan": slogan,
    "about_app": aboutApp,
    "website": website,
    "email": email,
    "address": address,
    "telepon": telepon,
    "mobile": mobile,
    "fax": fax,
    "logo": logo,
    "facebook": facebook,
    "twitter": twitter,
    "instagram": instagram,
    "google_map": googleMap,
  };
}
