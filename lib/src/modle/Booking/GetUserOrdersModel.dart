
import 'dart:convert';

GetUserOrdersModel getUserOrdersModelFromJson(String str) => GetUserOrdersModel.fromJson(json.decode(str));

String getUserOrdersModelToJson(GetUserOrdersModel data) => json.encode(data.toJson());

class GetUserOrdersModel {
  GetUserOrdersModel({
    this.orders,
  });

  List<Order>? orders;

  factory GetUserOrdersModel.fromJson(Map<String, dynamic> json) => GetUserOrdersModel(
    orders: json["orders"] == null ? [] : List<Order>.from(json["orders"].map((x) => Order.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "orders": orders == null ? null : List<dynamic>.from(orders!.map((x) => x.toJson())),
  };
}

class Order {
  Order({
    this.orderId,
    this.orderType,
    this.storeIdFk,
    this.orderDate,
    this.orderTime,
    this.payType,
    this.allSum,
    this.promoCodeFk,
    this.promoCodePercent,
    this.customerId,
    this.customerName,
    this.customerMob,
    this.customerAddress,
    this.status,
    this.created,
    this.storeName,
    this.details,
  });

  String? orderId;
  String? orderType;
  String? storeIdFk;
  String? orderDate;
  String? orderTime;
  dynamic payType;
  String? allSum;
  String? promoCodeFk;
  String? promoCodePercent;
  String? customerId;
  String? customerName;
  String? customerMob;
  String? customerAddress;
  String? status;
  DateTime? created;
  String? storeName;
  List<Detail>? details;

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    orderId: json["order_id"]?.toString(),
    orderType: json["order_type"]?.toString(),
    storeIdFk: json["store_id_fk"]?.toString(),
    orderDate: json["order_date"]?.toString(),
    orderTime: json["order_time"]?.toString(),
    payType: json["pay_type"],
    allSum: json["all_sum"]?.toString(),
    promoCodeFk: json["promo_code_fk"]?.toString(),
    promoCodePercent: json["promo_code_percent"]?.toString(),
    customerId: json["customer_id"]?.toString(),
    customerName: json["customer_name"]?.toString(),
    customerMob: json["customer_mob"]?.toString(),
    customerAddress: json["customer_address"]?.toString(),
    status: json["status"]?.toString(),
    created: json["created"] == null ? null : DateTime.parse(json["created"]),
    storeName: json["store_name"]?.toString(),
    details: json["details"] == null ? [] : List<Detail>.from(json["details"].map((x) => Detail.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "order_id": orderId,
    "order_type": orderType,
    "store_id_fk": storeIdFk,
    "order_date": orderDate,
    "order_time": orderTime,
    "pay_type": payType,
    "all_sum": allSum,
    "promo_code_fk": promoCodeFk,
    "promo_code_percent": promoCodePercent,
    "customer_id": customerId,
    "customer_name": customerName,
    "customer_mob": customerMob,
    "customer_address": customerAddress,
    "status": status,
    "created": created?.toIso8601String(),
    "store_name": storeName,
    "details": details == null ? null : List<dynamic>.from(details!.map((x) => x.toJson())),
  };
}

class Detail {
  Detail({
    this.id,
    this.orderIdFk,
    this.serviceIdFk,
    this.servicePrice,
    this.quantity,
    this.fe2AName,
  });

  String? id;
  String? orderIdFk;
  String? serviceIdFk;
  String? servicePrice;
  String? quantity;
  String? fe2AName;

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
    id: json["id"]?.toString(),
    orderIdFk: json["order_id_fk"]?.toString(),
    serviceIdFk: json["service_id_fk"]?.toString(),
    servicePrice: json["service_price"]?.toString(),
    quantity: json["quantity"]?.toString(),
    fe2AName: json["fe2a_name"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_id_fk": orderIdFk,
    "service_id_fk": serviceIdFk,
    "service_price": servicePrice,
    "quantity": quantity,
    "fe2a_name": fe2AName,
  };
}

class CancelOrdersModel {
  CancelOrdersModel({
    this.success,
    this.message,
  });

  int? success;
  String? message;

  factory CancelOrdersModel.fromJson(Map<String, dynamic> json) => CancelOrdersModel(
    success: json["success"],
    message: json["message"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
  };
}

class GetOrderStatusModel {
  GetOrderStatusModel({
    this.orderStatus,
  });

  OrderStatus? orderStatus;

  factory GetOrderStatusModel.fromJson(Map<String, dynamic> json) => GetOrderStatusModel(
    orderStatus: json["order_status"] == null ? null : OrderStatus.fromJson(json["order_status"]),
  );

  Map<String, dynamic> toJson() => {
    "order_status": orderStatus?.toJson(),
  };
}

class OrderStatus {
  OrderStatus({
    this.neworder,
    this.inprogress,
    this.cancelled,
    this.completed,
  });

  String? neworder;
  String? inprogress;
  String? cancelled;
  String? completed;

  factory OrderStatus.fromJson(Map<String, dynamic> json) => OrderStatus(
    neworder: json["neworder"]?.toString(),
    inprogress: json["inprogress"]?.toString(),
    cancelled: json["cancelled"]?.toString(),
    completed: json["completed"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "neworder": neworder,
    "inprogress": inprogress,
    "cancelled": cancelled,
    "completed": completed,
  };
}
