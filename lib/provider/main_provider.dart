import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:metaposcdstabletapp/constants/app_constant.dart';
import 'package:metaposcdstabletapp/server/response/cat_model.dart';
import 'package:metaposcdstabletapp/utils/theme_preference.dart';
import 'package:http/http.dart' as http;
import 'package:metaposcdstabletapp/utils/utils.dart';

class MainProvider with ChangeNotifier {
  int currentMenu = 0;
  String selectedCat='0';
  String selectedCatName='Home';
  menuIndexChange(int value,String selectedCat,String selectedCatName) {
    currentMenu = value;
    this.selectedCat = selectedCat;
    this.selectedCatName = selectedCatName;
    notifyListeners();
  }

  List<CatData> _catList = [];

  List<CatData> get catList => _catList;

  Future getCategory() async {
    try {
      var body = {"type": "POS"};
      http.Response response =
      await http.post(Uri.parse(AppConstant.getCategory), body: body);
      Utils.printConsoleData(response.body);
      if (response.statusCode == 200) {
        CatModel catModel = CatModel.fromJson(jsonDecode(response.body));
        _catList = [CatData(id: 0, name: "Home", subCategory: [])];
        _catList.addAll(catModel.data);
        notifyListeners();
      } else {}
    } catch (e) {}
  }
}
