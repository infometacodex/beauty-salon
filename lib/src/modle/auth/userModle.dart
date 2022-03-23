class UserModle {
  UserModle({this.success, this.code, this.data, this.message});

  bool success;
  int code;
  List<User> data;
  String message;

  factory UserModle.fromJson(Map<String, dynamic> json) => UserModle(
    success: json["success"] == null ? null : json["success"],
    code: json["code"] == null ? null : json["code"],
    data: json["data"] == null
        ? null
        : List<User>.from(json["data"].map((x) => User.fromJson(x))),
    message: json["message"] == null ? null : json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success == null ? null : success,
    "code": code == null ? null : code,
    "data": data == null
        ? null
        : List<dynamic>.from(data.map((x) => x.toJson())),
    "message": message == null ? null : message,
  };
}

class User {
  User({this.id, this.fullName, this.phone, this.email, this.accessToken});

  int id;
  String fullName;
  String phone;
  String email;
  String accessToken;

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"] == null ? null : json["id"],
    fullName: json["full_name"] == null ? null : json["full_name"],
    phone: json["phone"] == null ? null : json["phone"],
    email: json["email"] == null ? null : json["email"],
    accessToken: json["access_token"] == null ? null : json["access_token"],
  );

  Map<String, dynamic> toJson() => {
    "id": id == null ? null : id,
    "full_name": fullName == null ? null : fullName,
    "phone": phone == null ? null : phone,
    "email": email == null ? null : email,
    "access_token": accessToken == null ? null : accessToken,
  };
}
