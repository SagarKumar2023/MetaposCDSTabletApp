import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';

class CartItemWidget extends StatefulWidget {
  const CartItemWidget({Key? key}) : super(key: key);

  @override
  State<CartItemWidget> createState() => _CartItemWidgetState();
}

class _CartItemWidgetState extends State<CartItemWidget> {
  int customIndex =-1;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ColorUtils.colorWhite.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 16,
      child: Container(
        width: MediaQuery.of(context).size.width/1.5,
        height: MediaQuery.of(context).size.height/1.1,
        margin: EdgeInsets.only(bottom: 20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: ProText('Your Favorite Cart',style: StyleUtils.t700_24.copyWith(color: ColorUtils.colorBlack),textAlign: TextAlign.center,)),
                InkWell(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Container(
                      height: 34,
                      alignment: Alignment.topRight,
                      margin: const EdgeInsets.all(8),
                      child: const Icon(Icons.cancel_outlined,size: 30,color: Colors.red,)),
                ),
              ],
            ),

           // const Divider(),
            Expanded(
              child: ListView.separated(
                itemCount:10,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Card(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(AssetUtils.burgerPng,width: 60,height: 60,),
                              horizontalSpace(20),
                              Expanded(
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Grilled Burger",
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w700,
                                                color: ColorUtils.colorBlack),
                                          ),
                                          Visibility(
                                            visible: true,

                                            child: InkWell(
                                              onTap: (){
                                                // onCustomIndexChange(index);

                                                setState(() {
                                                  customIndex = index;
                                                });
                                              },
                                              child: Row(
                                                children: [
                                                  ProText('Customizations',style: StyleUtils.t400_14,),
                                                  Icon(customIndex == index?Icons.arrow_drop_down:Icons.arrow_drop_up_outlined)
                                                ],
                                              ),
                                            ),
                                          ),

                                          Visibility(
                                            visible: customIndex == index,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text.rich(TextSpan(
                                                    text: 'Remove: ',
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w700,
                                                        color: Colors.red),
                                                    children: [
                                                      TextSpan(
                                                        text: "Panner, Cheese",
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.normal,
                                                            color: Colors.black),
                                                      )
                                                    ])),
                                                const SizedBox(height: 3,),
                                                Text.rich(TextSpan(
                                                    text: 'AddOn: ',
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w700,
                                                        color: Colors.green),
                                                    children: [
                                                      TextSpan(
                                                        text: "Panner X 1, Cheese X 1",
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.normal,
                                                            color: Colors.black),
                                                      )
                                                    ])),

                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Container(
                              //   margin: EdgeInsets.only(left: 5,right: 5),
                              //   height: 40,
                              //   color: Colors.blue,
                              //   width: 2,
                              // ),
                              Align(
                                alignment: Alignment.topRight,
                                child: Text.rich(TextSpan(
                                    text: '\$10.00 x 1 = ',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: ColorUtils.colorBlack),
                                    children: [
                                      TextSpan(
                                        text: '\$10.00',
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color: ColorUtils.primaryColor),
                                      )
                                    ])),
                              ),
                            ],
                          ),


                          verticalSpace(20),
                          Row(
                            children: [
                              Container(
                                height: 45,
                                width: 45,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: ColorUtils.colorBlack.withOpacity(0.9))
                                ),
                                child: Icon(Icons.add,color: ColorUtils.colorGreen,size: 30,),
                              ),
                              horizontalSpace(5),
                              Expanded(

                                child: Container(

                                  height: 45,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: ColorUtils.colorBlack.withOpacity(0.9))
                                  ),
                                  child: ProText(
                                    "1",
                                    style: StyleUtils.t600_16,
                                  ),
                                ),
                              ),
                              horizontalSpace(5),
                              Container(
                                height: 45,
                                width: 45,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: ColorUtils.colorBlack.withOpacity(0.9))
                                ),
                                child: Icon(Icons.remove,color: ColorUtils.colorGreen,size: 30,),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Divider(height: 10,);
                },
              ),
            )

          ],
        ),
      ),
    );
  }
}
