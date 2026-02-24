class CatModel {
  CatModel({
    required this.error,
    required this.message,
    required this.data,
  });
  late final String error;
  late final String message;
  late final List<CatData> data;
  late final List<ComboData> comboData;
  late final List<HalfNHalfData> halfNHalfData;

  CatModel.fromJson(Map<String, dynamic> json){
    error = json['error'];
    message = json['message'];
    data = List.from(json['data']).map((e)=>CatData.fromJson(e)).toList();
    comboData = List.from(json['combo_data']).map((e)=>ComboData.fromJson(e)).toList();
    if(json['half_n_half_data'] != null) {
      halfNHalfData = List.from(json['half_n_half_data']).map((e) =>
          HalfNHalfData.fromJson(e)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['error'] = error;
    _data['message'] = message;
    _data['data'] = data.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class CatData {
  CatData({
    required this.id,
    required this.name,
    required this.subCategory,
  });
  late final int id;
  late final String name;
  late final List<SubCategory> subCategory;

  CatData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    subCategory = List.from(json['sub_category']).map((e)=>SubCategory.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['sub_category'] = subCategory.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class SubCategory {
  SubCategory({
    required this.id,
    required this.name,
  });
  late final int id;
  late final String name;

  SubCategory.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    return _data;
  }
}

class ComboData {
  ComboData({
    required this.id,
    required this.name,
    required this.discount,
    required this.noOfItems,
    required this.amount,
    required this.desc,
    required this.showApp,
    required this.showWeb,
    required this.showPos,
    required this.showQrcode,
    required this.deafultProductId,
    required this.deafultProductName,
    required this.allCategory,
    required this.categoryList,
    required this.allFoods,
    required this.foodList,
  });
  late final int id;
  late final String name;
  late final String discount;
  late final int noOfItems;
  late final String amount;
  late final String desc;
  late final int showApp;
  late final int showWeb;
  late final int showPos;
  late final int showQrcode;
  late final int deafultProductId;
  late final String deafultProductName;
  late final int allCategory;
  late final List<CategoryList> categoryList;
  late final int allFoods;
  late final List<FoodList> foodList;

  ComboData.fromJson(Map<String, dynamic> json){
    id = json['id']??0;
    name = json['name']??'';
    discount = json['discount']??'0';
    noOfItems = json['no_of_items']??0;
    amount = json['amount']??'0';
    desc = json['desc']??'';
    showApp = json['show_app']??1;
    showWeb = json['show_web']??1;
    showPos = json['show_pos']??1;
    showQrcode = json['show_qrcode']??1;
    deafultProductId = json['deafult_product_id']??-1;
    deafultProductName = json['deafult_product_name']??'';
    allCategory = json['allCategory']??0;
    categoryList = List.from(json['Category_list']).map((e)=>CategoryList.fromJson(e)).toList();
    allFoods = json['allFoods']??0;
    foodList = List.from(json['food_list']).map((e)=>FoodList.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['discount'] = discount;
    _data['no_of_items'] = noOfItems;
    _data['amount'] = amount;
    _data['desc'] = desc;
    _data['show_app'] = showApp;
    _data['show_web'] = showWeb;
    _data['show_pos'] = showPos;
    _data['show_qrcode'] = showQrcode;
    _data['deafult_product_id'] = deafultProductId;
    _data['deafult_product_name'] = deafultProductName;
    _data['allCategory'] = allCategory;
    _data['Category_list'] = categoryList.map((e)=>e.toJson()).toList();
    _data['allFoods'] = allFoods;
    _data['food_list'] = foodList.map((e)=>e.toJson()).toList();
    return _data;
  }
}
class FoodList {
  FoodList({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.imageid,
    required this.price,
    required this.discountprice,
    required this.desc,
    required this.restaurant,
    required this.category,
    required this.ingredients,
    required this.unit,
    required this.packageCount,
    required this.weight,
    required this.canDelivery,
    required this.stars,
    required this.published,
    required this.extras,
    required this.nutritions,
    required this.contains,
    required this.sequence,
    required this.soldOut,
    required this.images,
    required this.showApp,
    required this.showWeb,
    required this.showPos,
    required this.showQrcode,
  });
  late final int id;
  late final String createdAt;
  late final String updatedAt;
  late final String name;
  late final String imageid;
  late final String price;
  late final String discountprice;
  late final String desc;
  late final int restaurant;
  late final int category;
  late final String ingredients;
  late final String unit;
  late final int packageCount;
  late final int weight;
  late final int canDelivery;
  late final int stars;
  late final int published;
  late final int extras;
  late final int nutritions;
  late final String contains;
  late final int sequence;
  late final int soldOut;
  late final String images;
  late final int showApp;
  late final int showWeb;
  late final int showPos;
  late final int showQrcode;

  FoodList.fromJson(Map<String, dynamic> json){
    id = json['id'];
    createdAt = json['created_at']??'';
    updatedAt = json['updated_at']??'';
    name = json['name'];
    imageid = json['imageid']??'';
    price = json['price'];
    discountprice = json['discountprice']??'';
    desc = json['desc']??'';
    restaurant = json['restaurant'];
    category = json['category'];
    ingredients = json['ingredients']??'';
    unit = json['unit']??'';
    packageCount = json['packageCount'];
    weight = json['weight'];
    canDelivery = json['canDelivery'];
    stars = json['stars'];
    published = json['published'];
    extras = json['extras'];
    nutritions = json['nutritions'];
    contains = json['contains']??'';
    sequence = json['sequence'];
    soldOut = json['sold_out'];
    images = json['images']??'';
    showApp = json['show_app'];
    showWeb = json['show_web'];
    showPos = json['show_pos'];
    showQrcode = json['show_qrcode'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['created_at'] = createdAt;
    _data['updated_at'] = updatedAt;
    _data['name'] = name;
    _data['imageid'] = imageid;
    _data['price'] = price;
    _data['discountprice'] = discountprice;
    _data['desc'] = desc;
    _data['restaurant'] = restaurant;
    _data['category'] = category;
    _data['ingredients'] = ingredients;
    _data['unit'] = unit;
    _data['packageCount'] = packageCount;
    _data['weight'] = weight;
    _data['canDelivery'] = canDelivery;
    _data['stars'] = stars;
    _data['published'] = published;
    _data['extras'] = extras;
    _data['nutritions'] = nutritions;
    _data['contains'] = contains;
    _data['sequence'] = sequence;
    _data['sold_out'] = soldOut;
    _data['images'] = images;
    _data['show_app'] = showApp;
    _data['show_web'] = showWeb;
    _data['show_pos'] = showPos;
    _data['show_qrcode'] = showQrcode;
    return _data;
  }



}
class CategoryList {
  CategoryList({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.imageid,
    required this.sequence,
    required this.desc,
    required this.visible,
    required this.parent,
    required this.type,
  });
  late final int id;
  late final String createdAt;
  late final String updatedAt;
  late final String name;
  late final int imageid;
  late final int sequence;
  late final String desc;
  late final int visible;
  late final int parent;
  late final String type;

  CategoryList.fromJson(Map<String, dynamic> json){
    id = json['id'];
    createdAt = json['created_at']??'';
    updatedAt = json['updated_at']??'';
    name = json['name']??'';
    imageid = json['imageid'];
    sequence = json['sequence'];
    desc = json['desc']??'';
    visible = json['visible'];
    parent = json['parent'];
    type = json['type']??'';
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['created_at'] = createdAt;
    _data['updated_at'] = updatedAt;
    _data['name'] = name;
    _data['imageid'] = imageid;
    _data['sequence'] = sequence;
    _data['desc'] = desc;
    _data['visible'] = visible;
    _data['parent'] = parent;
    _data['type'] = type;
    return _data;
  }
}

class HalfNHalfData {
  HalfNHalfData({
    required this.id,
    required this.name,
    required this.desc,
    required this.showApp,
    required this.showWeb,
    required this.showPos,
    required this.showQrcode,
    required this.allFoods,
    required this.foodList,
  });
  late final int id;
  late final String name;
  late final String desc;
  late final int showApp;
  late final int showWeb;
  late final int showPos;
  late final int showQrcode;
  late final int allFoods;
  late final List<HalfFoodList> foodList;

  HalfNHalfData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    desc = json['desc'];
    showApp = json['show_app'];
    showWeb = json['show_web'];
    showPos = json['show_pos'];
    showQrcode = json['show_qrcode'];
    allFoods = json['allFoods'];
    foodList = List.from(json['food_list']).map((e)=>HalfFoodList.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['desc'] = desc;
    _data['show_app'] = showApp;
    _data['show_web'] = showWeb;
    _data['show_pos'] = showPos;
    _data['show_qrcode'] = showQrcode;
    _data['allFoods'] = allFoods;
    _data['food_list'] = foodList.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class HalfFoodList {
  HalfFoodList({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.discountprice,
    required this.desc,
    required this.prodQty,
    required this.soldOut,
    required this.ingredients,
    required this.variantDataArray,
    required this.containsData,
    required this.contains,
    required this.foodAddons,
    required this.addonsDataArray,
    required this.catId,
    required this.catName,
    required this.type,
    required this.makemyown,
    required this.chooseNumberItems,
  });
  late final int id;
  late final String name;
  late final String imagePath;
  late final String price;
  late final String discountprice;
  late final String desc;
  late final int prodQty;
  late final int soldOut;
  late final String ingredients;
  late final List<VariantDataArray> variantDataArray;
  late final List<String> containsData;
  late final String contains;
  late final String foodAddons;
  late final List<AddonsDataArray> addonsDataArray;
  late final int catId;
  late final String catName;
  late final String type;
  late final int makemyown;
  late final int chooseNumberItems;

  HalfFoodList.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    imagePath = json['image_path'];
    price = json['price'].toString();
    discountprice = json['discountprice'];
    desc = json['desc'];
    prodQty = json['prod_qty'];
    soldOut = json['sold_out'];
    ingredients = json['ingredients'];
    variantDataArray = List.from(json['variantDataArray']).map((e)=>VariantDataArray.fromJson(e)).toList();
    containsData = List.castFrom<dynamic, String>(json['contains_data']);
    contains = json['contains'];
    foodAddons = json['food_addons'];
    addonsDataArray = List.from(json['addonsDataArray']).map((e)=>AddonsDataArray.fromJson(e)).toList();
    catId = json['cat_id'];
    catName = json['cat_name'];
    type = json['type'];
    makemyown = json['makemyown'];
    chooseNumberItems = json['choose_number_items'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['image_path'] = imagePath;
    _data['price'] = price;
    _data['discountprice'] = discountprice;
    _data['desc'] = desc;
    _data['prod_qty'] = prodQty;
    _data['sold_out'] = soldOut;
    _data['ingredients'] = ingredients;
    _data['variantDataArray'] = variantDataArray.map((e)=>e.toJson()).toList();
    _data['contains_data'] = containsData;
    _data['contains'] = contains;
    _data['food_addons'] = foodAddons;
    _data['addonsDataArray'] = addonsDataArray.map((e)=>e.toJson()).toList();
    _data['cat_id'] = catId;
    _data['cat_name'] = catName;
    _data['type'] = type;
    _data['makemyown'] = makemyown;
    _data['choose_number_items'] = chooseNumberItems;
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
    required this.price,
    required this.dprice,
    required this.prodQty,
  });
  late final int id;
  late final String createdAt;
  late final String updatedAt;
  late final int food;
  late final String name;
  late final String variantType;
  late final int imageid;
  late final String price;
  late final String dprice;
  late final int prodQty;

  VariantDetail.fromJson(Map<String, dynamic> json){
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    food = json['food'];
    name = json['name'];
    variantType = json['variant_type'];
    imageid = json['imageid'];
    price = json['price'];
    dprice = json['dprice'];
    prodQty = json['prod_qty'];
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
    _data['prod_qty'] = prodQty;
    return _data;
  }
}

class AddonsDataArray {
  AddonsDataArray({
    required this.addonsId,
    required this.addonsName,
    required this.addonsPrice,
  });
  late final int addonsId;
  late final String addonsName;
  late final String addonsPrice;

  AddonsDataArray.fromJson(Map<String, dynamic> json){
    addonsId = json['addons_id'];
    addonsName = json['addons_name'];
    addonsPrice = json['addons_price'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['addons_id'] = addonsId;
    _data['addons_name'] = addonsName;
    _data['addons_price'] = addonsPrice;
    return _data;
  }
}