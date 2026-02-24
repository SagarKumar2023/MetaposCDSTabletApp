import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/ui/home/product/widget/customise_product_widget.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

class VaraintWidget extends StatefulWidget {
  const VaraintWidget({Key? key}) : super(key: key);

  @override
  State<VaraintWidget> createState() => _VaraintWidgetState();
}

class _VaraintWidgetState extends State<VaraintWidget> {
  List<dynamic> varientType = [
    {"name":"Size"},
    {"name":"Base"},
  ];
  int selectedVarientType = 0;
  int selectedVarient = -1;
  @override
  Widget build(BuildContext context) {
    BorderRadiusGeometry radius = const BorderRadius.only(
      topLeft: Radius.circular(24.0),
      topRight: Radius.circular(24.0),
    );
    return  Scaffold(
      backgroundColor: ColorUtils.colorWhite.withOpacity(0.9),
      body: Column(
        children: [
          verticalSpace(60),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      bounce.Bounce(
                        duration: const Duration(milliseconds: 100),
                          onPressed: (){
                          Navigator.pop(context);
                          },
                          child: FadeIn(child: Image.asset(AssetUtils.logoMonoPng,height: 130,))),
                      verticalSpace(20),
                      ListView.builder(
                          itemCount: varientType.length,
                          shrinkWrap: true,
                          itemBuilder: (context,index){
                            return  selectedVarientType==index?FlipInX(
                              child: bounce.Bounce(
                                duration: const Duration(
                                    milliseconds: 100
                                ),
                                onPressed: (){
                                  setState(() {
                                    selectedVarientType = index;
                                  });
                                },
                                child: SlideInLeft(
                                  child: Card(
                                    color: selectedVarientType==index?ColorUtils.colorGreen:ColorUtils.colorWhite,
                                    child: ListTile(
                                      leading: Image.asset(AssetUtils.burgerPng,height: 24,),
                                      horizontalTitleGap: 20,
                                      title: ProText(varientType[index]["name"],style: StyleUtils.t600_16,),
                                    ),
                                  ),
                                ),
                              ),
                            ):FlipInY(
                              child: bounce.Bounce(
                                duration: const Duration(
                                    milliseconds: 100
                                ),
                                onPressed: (){
                                  setState(() {
                                    selectedVarientType = index;
                                  });
                                },
                                child: SlideInLeft(
                                  child: Card(
                                    color: selectedVarientType==index?ColorUtils.colorGreen:ColorUtils.colorWhite,
                                    child: ListTile(
                                      leading: Image.asset(AssetUtils.burgerPng,height: 24,),
                                      horizontalTitleGap: 20,
                                      title: ProText(varientType[index]["name"],style: StyleUtils.t600_16,),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                    ],
                  ),
                ),
                horizontalSpace(20),
                Expanded(flex: 3,
                    child: variantDataView())
              ],
            ),
          )
        ],
      ),
    );
  }

  List<dynamic> varientdata = [
    {"name":"Small","image":AssetUtils.burgerPng,},
    {"name":"Regular","image":AssetUtils.burgerPng},
    {"name":"Large","image":AssetUtils.burgerPng},
  ];

  Widget variantDataView(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        verticalSpace(80),
        ProText("Veg Bugger",style: StyleUtils.t700_20.copyWith(color: ColorUtils.primaryColor),),
        verticalSpace(20),
        ProText("Select variant of your choice",style: StyleUtils.t700_24.copyWith(color: ColorUtils.colorBlack),),
        Expanded(
          child: GridView.builder(
              itemCount: varientdata.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8
              ),
              itemBuilder: (context,index){
                return SlideInUp(child: gridCardView(varientdata[index]['name'], varientdata[index]['image'],index));
              }),
        ),

      ],
    );
  }

  Widget gridCardView(String food, String image,int index){
    return bounce.Bounce(
      duration: const Duration(milliseconds: 100),
      onPressed: (){
        //Navigator.pushNamed(context, RoutesName.variantView);
        setState(() {
          selectedVarient = index;
        });
        // showAnimatedDialog(
        //   context: context,
        //   barrierDismissible: true,
        //   builder: (BuildContext context) {
        //     return const CustomiseProductWidget();
        //   },
        //   animationType: DialogTransitionType.slideFromBottomFade,
        //   curve: Curves.fastOutSlowIn,
        //   duration: const Duration(seconds: 1),
        // ).then((value) {
        //   if(value != null){
        //     Navigator.pop(context,true);
        //   }
        // });
      },
      child: Card(
        child: Container(
          padding: const EdgeInsets.all(10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: selectedVarient == index?ColorUtils.primaryColor:ColorUtils.colorWhite,width: 2),
            borderRadius: BorderRadius.circular(4)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(image,height: 100,width: 100,),
              verticalSpace(15),
              Row(
                children: [
                  Expanded(child: ProText(food,style: StyleUtils.t700_16,textAlign: TextAlign.left,)),
                  ProText('\$5.50',style: StyleUtils.t700_18.copyWith(color: ColorUtils.primaryColor),),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
