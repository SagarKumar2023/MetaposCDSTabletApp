class ProductDetialModel {
  ProductDetialModel({
    this.error,
    this.message,
    this.data,
  });
  String? error;
  String? message;
  ProductDetailData? data;

  ProductDetialModel.fromJson(Map<String, dynamic> json){
    error = json['error'];
    message = json['message'];
    data = ProductDetailData.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['error'] = error;
    _data['message'] = message;
    _data['data'] = data!.toJson();
    return _data;
  }
}

class ProductDetailData {
  ProductDetailData({
    this.id,
    this.name,
    this.imagePath,
    this.price,
    this.discountprice,
    this.desc,
    this.soldOut,
    this.variantDataArray,
    this.containsData,
    this.contains,
    this.foodAddons,
    this.addonsDataArray,
    this.makemyown,
    this.prod_qty,
  });
  int? id;
  String? name;
  String? imagePath;
  String? price;
  String? discountprice;
  String? desc;
  int? soldOut;
  List<VariantDataArray>? variantDataArray;
  List<String>? containsData;
  String? contains;
  String? foodAddons;
  List<AddonsDataArray>? addonsDataArray;
  List<String>? ingredients;
  int? choose_number_items;
  int? makemyown;
  int? prod_qty;

  ProductDetailData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    imagePath = json['image_path'];
    price = json['price'];
    discountprice = json['discountprice'];
    desc = json['desc'];
    soldOut = json['sold_out'];
    variantDataArray = List.from(json['variantDataArray']).map((e)=>VariantDataArray.fromJson(e)).toList();
    containsData = List.castFrom<dynamic, String>(json['contains_data']);
    contains = json['contains'];
    foodAddons = json['food_addons'];
    addonsDataArray = List.from(json['addonsDataArray']).map((e)=>AddonsDataArray.fromJson(e)).toList();
    if(json['ingredients'] != null) {
      ingredients = List.castFrom<dynamic, String>(json['ingredients']);
    }else{
      ingredients = [];
    }
    choose_number_items = json['choose_number_items']??0;
    makemyown = json['makemyown']??0;
    prod_qty = json['prod_qty'];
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
    _data['variantDataArray'] = variantDataArray!.map((e)=>e.toJson()).toList();
    _data['contains_data'] = containsData;
    _data['contains'] = contains;
    _data['food_addons'] = foodAddons;
    _data['addonsDataArray'] = addonsDataArray!.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class VariantDataArray {
  VariantDataArray({
    required this.variantName,
    required this.variantDetail,
  });
  late final String variantName;
  late final List<VariantDetail> variantDetail;

  VariantDataArray.fromJson(Map<String, dynamic> json){
    variantName = json['variant_name'];
    variantDetail = List.from(json['variant_detail']).map((e)=>VariantDetail.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['variant_name'] = variantName;
    _data['variant_detail'] = variantDetail.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class VariantDetail {
  VariantDetail({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.food,
    required this.name,
    required this.variantType,
    required this.imageid,
    required this.prod_qty,
    required this.price,
    required this.dprice,
  });
  late final int id;
  late final String createdAt;
  late final String updatedAt;
  late final int food;
  late final String name;
  late final String variantType;
  late final int imageid;
  late final int prod_qty;
  late final String price;
  late final String dprice;

  VariantDetail.fromJson(Map<String, dynamic> json){
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    food = json['food'];
    prod_qty = json['prod_qty'];
    name = json['name'];
    variantType = json['variant_type'];
    imageid = json['imageid'];
    price = json['price'];
    dprice = json['dprice'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['created_at'] = createdAt;
    _data['updated_at'] = updatedAt;
    _data['food'] = food;
    _data['name'] = name;
    _data['variant_type'] = variantType;
    _data['imageid'] = imageid;
    _data['price'] = price;
    _data['dprice'] = dprice;
    return _data;
  }
}

class AddonsDataArray {
  AddonsDataArray({
    this.addonsName,
    this.addonsPrice,
    this.addonsId,
  });
  String? addonsName;
  String ?addonsPrice;
  int? addonsId;

  AddonsDataArray.fromJson(Map<String, dynamic> json){
    addonsName = json['addons_name'];
    addonsPrice = json['addons_price'];
    addonsId = json['addons_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['addons_name'] = addonsName;
    _data['addons_price'] = addonsPrice;
    _data['addons_id'] = addonsId;
    return _data;
  }
}