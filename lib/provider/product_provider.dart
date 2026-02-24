import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:metaposcdstabletapp/constants/app_constant.dart';
import 'package:metaposcdstabletapp/server/response/addon_model.dart';
//import 'package:metaposcdstabletapp/server/response/cat_model.dart';
import 'package:metaposcdstabletapp/server/response/product_detail_model.dart';
import 'package:metaposcdstabletapp/server/response/productlist_model.dart';
import 'package:metaposcdstabletapp/utils/theme_preference.dart';
import 'package:http/http.dart' as http;
import 'package:metaposcdstabletapp/utils/utils.dart';

class ProductProvider with ChangeNotifier {


  List<ProductListData> _productList = [];

  List<ProductListData> get productList => _productList;

  Future getProduct({String? id}) async {
    try {
      var data = {'category': id};
      http.Response response = await http.post(Uri.parse(AppConstant.getProduct), body: data);
      Utils.printConsoleData(response.body);
      if (response.statusCode == 200) {
        ProductListModel productModel = ProductListModel.fromJson(jsonDecode(response.body));
        _productList = productModel.data;
        notifyListeners();
      } else {}
    } catch (e) {}
  }



  ProductDetailData? _productDetailData;
  double _cartPrice = 0;
  double _productPrice = 0;
  List<String> _containsList = [];
  List<String> _ingredientsList = [];
  List<VariantDataArray> _varientList = [];
  List<AddonsDataArray> _addOnList = [];
 // List<CartModel> _cartList = [];

  List<bool> _addOnStatusList = [];
  List<bool> _removeContainStatusList = [];
  List<bool> _addIngredientsStatusList = [];

  List<String> _varientId = [];
  List<String> _varientName = [];
  List<String> _addOnNameList = [];
  List<String> _addOnIdList = [];
  final List<String> _nonContainNameList = [];
  final List<String> _ingredientsNameList = [];
  List<int> _varientData = [];

  List<int> get varientData => _varientData;

  double get cartPrice => _cartPrice;
  double get productPrice => _productPrice;

  List<String> get containsList => _containsList;
  List<String> get ingredientsList => _ingredientsList;

  List<VariantDataArray> get varientList => _varientList;

  List<AddonsDataArray> get addOnList => _addOnList;

  List<bool> get addOnStatusList => _addOnStatusList;

  List<bool> get removeContainStatusList => _removeContainStatusList;
  List<bool> get addIngredientsStatusList => _addIngredientsStatusList;

  ProductDetailData? get productDetailData => _productDetailData;

  List<String> get varientId => _varientId;
  List<String> get varientName => _varientName;
  List<String> get addOnNameList => _addOnNameList;
  List<String> get addOnIdList => _addOnIdList;
  List<String> get nonContainNameList => _nonContainNameList;
  List<String> get ingredientsNameList => _ingredientsNameList;

 // List<CartModel> get cartList => _cartList;

  List<AddonModel> _addOnModelList = [];
  List<AddonModel> get addOnModelList => _addOnModelList;
  Future getProductDetail({String? id}) async {
    try {
      var data = {'food': '$id'};
      http.Response response =
      await http.post(Uri.parse(AppConstant.getProductDetail), body: data);
      Utils.printConsoleData(response.body);
      if (response.statusCode == 200) {
        ProductDetialModel productDetailModel = ProductDetialModel.fromJson(jsonDecode(response.body));
        _containsList = [];
        _ingredientsList = [];
        _varientList = [];
        _addOnList = [];
        _addOnIdList = [];
        _addOnNameList = [];
        _addOnStatusList = [];
        _removeContainStatusList = [];
        _addIngredientsStatusList = [];
        _varientData = [];
        _addOnModelList = [];
        _varientId = [];
        _varientName = [];
        addOnNameList.clear();
        _nonContainNameList.clear();
        _ingredientsNameList.clear();
        if (productDetailModel.error == '0') {
          _productDetailData = productDetailModel.data;
          _containsList = _productDetailData!.containsData!;
          _ingredientsList = _productDetailData!.ingredients!;
          _varientList = _productDetailData!.variantDataArray!;
          _addOnList = _productDetailData!.addonsDataArray!;
          _cartPrice = double.parse(_productDetailData!.price!);
          _productPrice = double.parse(_productDetailData!.price!);
        }
        notifyListeners();
      } else {}
    } catch (e) {}
  }
}
