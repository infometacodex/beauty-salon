import 'dart:convert';

ChatModel chatModelFromJson(String str) => ChatModel.fromJson(json.decode(str));

String chatModelToJson(ChatModel data) => json.encode(data.toJson());

class ChatModel {
  ChatModel({
    this.id,
    this.to,
    this.from,
    this.username,
    this.sentAt,
    this.message,
  });

  String id;
  String to;
  String from;
  String username;
  String sentAt;
  String message;

  factory ChatModel.fromJson(Map<String, dynamic> json) => ChatModel(
        id: json["id"],
        to: json["to"],
        from: json["from"],
        username: json["username"],
        sentAt: json["sentAt"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "to": to,
        "from": from,
        "username": username,
        "sentAt": sentAt,
        "message": message,
      };
}