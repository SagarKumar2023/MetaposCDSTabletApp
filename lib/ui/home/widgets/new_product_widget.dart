import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';


class NewProductWidget extends StatelessWidget {
   NewProductWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Lottie.asset(AssetUtils.newJson,height: 30),
            ProText("What\'s New",style: StyleUtils.t700_24.copyWith(color: ColorUtils.colorBlack),),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: newListData.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context,index){
                    return index<2?newCardView(newListData[index]['name'], newListData[index]['image'], newListData[index]['tag'],true):SizedBox.shrink();
                  }),
            ),
            Expanded(
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: newListData.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context,index){
                    return index<4&&index>1?newCardView(newListData[index]['name'], newListData[index]['image'], newListData[index]['tag'],false):SizedBox.shrink();
                  }),
            ),
            Expanded(
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: newListData.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context,index){
                    return index<6&&index>3?newCardView(newListData[index]['name'], newListData[index]['image'], newListData[index]['tag'],false):SizedBox.shrink();
                  }),
            ),
          ],
        )
      ],
    );
  }

  List<dynamic> newListData = [
    {"name":"Pizza & Pasta","image":AssetUtils.pizzaPng,"tag":AssetUtils.nonVegPng},
    {"name":"Pasta & Pizza","image":AssetUtils.pastaPng,"tag":AssetUtils.vegPng},
    {"name":"Burgers","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Beverages","image":AssetUtils.drinkPng,"tag":AssetUtils.nonVegPng},
    {"name":"Drink & Pasta","image":AssetUtils.pastaPng,"tag":AssetUtils.nonVegPng},
    {"name":"Pizza & Pasta","image":AssetUtils.pizzaPng,"tag":AssetUtils.vegPng},
  ];
  Widget newCardView(String food, String image,String tag,bool newP){
    return SlideInRight(
      child: Card(
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              alignment: Alignment.center,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Image.asset(image,height: 90,width: 90,),
                  verticalSpace(20),
                  ProText(food,style: StyleUtils.t700_18,),
                  verticalSpace(10),
                ],
              ),
            ),
            Image.asset(tag,height: 30,),
            Container(
              alignment: Alignment.topRight,
              child: Visibility(
                  visible: newP,
                  child: Lottie.asset(AssetUtils.newJson,height: 40)),
            ),
          ],
        ),
      ),
    );

  }
}
