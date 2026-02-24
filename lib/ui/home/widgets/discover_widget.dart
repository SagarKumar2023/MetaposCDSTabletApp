import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';

class DiscoverWidget extends StatelessWidget {
  const DiscoverWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProText("Discover Our Menu",style: StyleUtils.t700_24.copyWith(color: ColorUtils.colorBlack),),
        verticalSpace(10),
        Row(
          children: [
            Expanded(child: discoverCardView("Pizza And Pasta", AssetUtils.pizzaPng,AssetUtils.vegPng)),
            Expanded(child: discoverCardView("Pasta And Pizza", AssetUtils.pastaPng,AssetUtils.nonVegPng))
          ],
        ),

        Row(
          children: [
            Expanded(child: discoverCardView("Burger & Beverages", AssetUtils.burgerPng,AssetUtils.nonVegPng)),
            Expanded(child: discoverCardView("Beverages", AssetUtils.drinkPng,AssetUtils.vegPng))
          ],
        ),
      ],
    );
  }

  Widget discoverCardView(String food, String image,String tag){
    return SlideInRight(
      child: Card(
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ProText(food,style: StyleUtils.t700_18,),
                  Image.asset(image,height: 100,width: 100,)
                ],
              ),
            ),
            Image.asset(tag,height: 30,)
          ],
        ),
      ),
    );

  }
}
