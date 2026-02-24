import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/provider/product_provider.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/routes/routes_name.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
import 'package:provider/provider.dart';

class ProductScreen extends StatefulWidget {
  final String catId;
  final String catName;
  const ProductScreen({Key? key,required this.catId,required this.catName}) : super(key: key);

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<ProductProvider>(context,listen: false).getProduct(id: widget.catId);
  }

  @override
  Widget build(BuildContext context) {
    return  Consumer<ProductProvider>(
      builder: (context,productProvider,_) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(50),
            Container(
                margin: const EdgeInsets.only(right: 5),
                child: Image.asset(AssetUtils.offerJpeg,)),
            verticalSpace(20),
            ProText(widget.catName,style: StyleUtils.t700_24.copyWith(color: ColorUtils.colorBlack),),

            Expanded(
              child: GridView.builder(
                itemCount: productProvider.productList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8
              ),
                  itemBuilder: (context,index){
                return index%3==0?SlideInLeft(child: gridCardView(productProvider.productList[index].id.toString(),productProvider.productList[index].name, AssetUtils.burgerPng, AssetUtils.vegPng,productProvider.productList[index].price)):index%3==1?SlideInUp(child: gridCardView(productProvider.productList[index].id.toString(),productProvider.productList[index].name, AssetUtils.burgerPng, AssetUtils.nonVegPng,productProvider.productList[index].price)):SlideInRight(child: gridCardView(productProvider.productList[index].id.toString(),productProvider.productList[index].name, AssetUtils.burgerPng, AssetUtils.vegPng,productProvider.productList[index].price));
                  }),
            ),

          ],
        );
      }
    );
  }

  List<dynamic> newListData = [
    {"name":"Veg Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Panner Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Stuff Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Heavy Stuff Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Grill Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Grill Panner Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Non Veg Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.nonVegPng},
    {"name":"Masala Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Masala Chicken Burgers","image":AssetUtils.burgerPng,"tag":AssetUtils.nonVegPng},
    {"name":"Achari Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Achari Chiken Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.nonVegPng},
    {"name":"Egg Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.nonVegPng},
    {"name":"Double Egg Burger","image":AssetUtils.burgerPng,"tag":AssetUtils.nonVegPng},
    {"name":"Burgers","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Burgers","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Burgers","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Burgers","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
    {"name":"Burgers","image":AssetUtils.burgerPng,"tag":AssetUtils.vegPng},
  ];

  Widget gridCardView(String productId,String food, String image,String tag,String price){
    return bounce.Bounce(
      duration: Duration(milliseconds: 100),
      onPressed: (){
        // Provider.of<ProductProvider>(context,listen: false).getProductDetail(id: productId).then((value) {
        //   //if()
        // });
      Navigator.pushNamed(context, RoutesName.variantView);
      },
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
                  Image.asset(image,height: 80,width: 80,),
                  verticalSpace(15),
                  ProText(food,style: StyleUtils.t700_16,textAlign: TextAlign.center,),
                  verticalSpace(10),
                  ProText('\$$price',style: StyleUtils.t700_18.copyWith(color: ColorUtils.primaryColor),),
                ],
              ),
            ),
            Image.asset(tag,height: 30,),
          ],
        ),
      ),
    );
  }
}
