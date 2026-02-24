import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/provider/main_provider.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';
import 'package:animate_do/animate_do.dart';
import 'package:provider/provider.dart';

class SideCatView extends StatefulWidget {
  const SideCatView({Key? key}) : super(key: key);

  @override
  State<SideCatView> createState() => _SideCatViewState();
}

class _SideCatViewState extends State<SideCatView> {

  // List<dynamic> catList = [
  //   {"name":"Home","icon":AssetUtils.homePng},
  //   {"name":"Burger","icon":AssetUtils.burgerPng},
  //   {"name":"Pizza","icon":AssetUtils.pizzaPng},
  //   {"name":"Drinks","icon":AssetUtils.drinkPng},
  //   {"name":"Pasta","icon":AssetUtils.pastaPng},
  //   {"name":"Burger","icon":AssetUtils.burgerPng},
  //   {"name":"Pizza","icon":AssetUtils.pizzaPng},
  //   {"name":"Drinks","icon":AssetUtils.drinkPng},
  //   {"name":"Pasta","icon":AssetUtils.pastaPng},
  // ];
  @override
  Widget build(BuildContext context) {
    return  Consumer<MainProvider>(
      builder: (context,mainProvider,_) {
        return Column(
          children: [
            bounce.Bounce(
              duration: Duration(milliseconds: 100),
                onPressed: ()=>Navigator.pop(context),
                child: FadeIn(child: Image.asset(AssetUtils.logoMonoPng,height: 130,))),
            verticalSpace(20),
            Expanded(
              child: ListView.builder(
                  itemCount: mainProvider.catList.length,
                  shrinkWrap: true,
                  itemBuilder: (context,index){
                    return  mainProvider.currentMenu==index?FlipInX(
                      child: bounce.Bounce(
                        duration: Duration(
                            milliseconds: 100
                        ),
                        onPressed: (){
                          mainProvider.menuIndexChange(index,mainProvider.catList[index].id.toString(),mainProvider.catList[index].name);
                        },
                        child: SlideInLeft(
                          child: Card(
                            color: mainProvider.currentMenu==index?ColorUtils.colorGreen:ColorUtils.colorWhite,
                            child: ListTile(
                              leading: Image.asset(AssetUtils.burgerPng,height: 24,),
                              horizontalTitleGap: 20,
                              title: ProText(mainProvider.catList[index].name,style: StyleUtils.t600_16,),
                            ),
                          ),
                        ),
                      ),
                    ):FlipInY(
                      child: bounce.Bounce(
                        duration: Duration(
                            milliseconds: 100
                        ),
                        onPressed: (){
                          mainProvider.menuIndexChange(index,mainProvider.catList[index].id.toString(),mainProvider.catList[index].name);
                        },
                        child: SlideInLeft(
                          child: Card(
                            color: mainProvider.currentMenu==index?ColorUtils.colorGreen:ColorUtils.colorWhite,
                            child: ListTile(
                              leading: Image.asset(AssetUtils.burgerPng,height: 24,),
                              horizontalTitleGap: 20,
                              title: ProText(mainProvider.catList[index].name,style: StyleUtils.t600_16,),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
            )
          ],
        );
      }
    );
  }
}
