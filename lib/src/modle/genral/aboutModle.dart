class AboutModle {
  AboutModle({this.success, this.data, this.message, this.code});

  bool success;
  List<Datum> data;
  String message;
  int code;

  factory AboutModle.fromJson(Map<String, dynamic> json) => AboutModle(
        success: json["success"] == null ? null : json["success"],
        data: json["data"] == null
            ? null
            : List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        message: json["message"] == null ? null : json["message"],
        code: json["code"] == null ? null : json["code"],
      );
}

class Datum {
  Datum({this.id, this.title, this.details, this.image});

  int id;
  String title;
  String details;
  String image;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"] == null ? null : json["id"],
        title: json["title"] == null ? null : json["title"],
        details: json["details"] == null ? null : json["details"],
        image: json["image"] == null ? null : json["image"],
      );
}
