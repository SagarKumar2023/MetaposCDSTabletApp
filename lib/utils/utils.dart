import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';

class Utils {
  static void hideKeyBoard() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    FocusManager.instance.primaryFocus?.unfocus();
  }

  static double averageRating(List<int> rating){
    var avgRating = 0;
    for(int i = 0 ; i< rating.length ; i++){
      avgRating = avgRating + rating[i];
    }
    return double.parse((avgRating/rating.length).toStringAsFixed(1)) ;
  }

  static void fieldFocusChange(BuildContext context , FocusNode current , FocusNode nextFocus){
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }


  static printConsoleData(String message){
    if(!kReleaseMode) {
      log(message.toString());
    }
  }






  static snackBar(String message, BuildContext context){
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        content: Text(message ))
    );
  }

  static Widget loader(){
    return Container(
      color: Colors.black26,
      height: double.maxFinite,
      width: double.maxFinite,
      child: const Center(child: CircularProgressIndicator(color: ColorUtils.primaryColor,
      strokeWidth: 2.0,backgroundColor: ColorUtils.backgroundColor,
      ))
    );
  }

}

// class DateChanger{
// String monthDateFormate(String date){
//   print("getnew ${date.toString()}");
//   var inputFormat = DateFormat('yyyy-MM-dd');
//   var date1 = inputFormat.parse(date.toString());
//   var outputFormat = DateFormat('MM-dd-yyyy');
//   var date2 = outputFormat.format(date1);
//   return date2.toString();
// }
// }