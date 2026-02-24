class ProductListModel {
  ProductListModel({
    required this.error,
    required this.message,
    required this.data,
  });
  late final String error;
  late final String message;
  late final List<ProductListData> data;

  ProductListModel.fromJson(Map<String, dynamic> json){
    error = json['error'];
    message = json['message'];
    data = List.from(json['data']).map((e)=>ProductListData.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['error'] = error;
    _data['message'] = message;
    _data['data'] = data.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class ProductListData {
  ProductListData({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.discountprice,
    required this.desc,
    required this.soldOut,
    required this.show_qrcode,
  });
  late final int id;
  late final String name;
  late final String imagePath;
  late final String price;
  late final String discountprice;
  late final String desc;
  late final int soldOut;
  late final int show_qrcode;

  ProductListData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    imagePath = json['image_path'];
    price = json['price'];
    discountprice = json['discountprice'];
    desc = json['desc'];
    soldOut = json['sold_out'];
    show_qrcode = json['show_qrcode'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['image_path'] = imagePath;
    _data['price'] = price;
    _data['discountprice'] = discountprice;
    _data['desc'] = desc;
    _data['sold_out'] = soldOut;
    return _data;
  }
}