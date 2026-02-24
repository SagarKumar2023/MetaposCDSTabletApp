import 'package:animate_do/animate_do.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/provider/main_provider.dart';
import 'package:metaposcdstabletapp/ui/home/home_screen.dart';
import 'package:metaposcdstabletapp/ui/home/product/product_screen.dart';
import 'package:metaposcdstabletapp/ui/main_screen/widget/cart_item_dialog.dart';
import 'package:metaposcdstabletapp/ui/main_screen/widget/side_cat_view.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<MainProvider>(context, listen: false).getCategory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.colorWhite.withOpacity(0.9),
      resizeToAvoidBottomInset: true,
      body: Consumer<MainProvider>(builder: (context, mainProvider, _) {
        return Column(
          children: [
            verticalSpace(60),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(flex: 1, child: SideCatView()),
                  horizontalSpace(20),
                  Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          Expanded(
                            child: mainProvider.currentMenu == 0
                                ? const HomeScreen()
                                : ProductScreen(
                                    catId: mainProvider.selectedCat,
                                    catName: mainProvider.selectedCatName,
                                  ),
                          ),

                          //  Divider(color: ColorUtils.colorBlack,height: 10,),
                          verticalSpace(7),

                          SlideInUp(
                            duration: const Duration(seconds: 1),
                            child: Container(
                              margin:
                                  const EdgeInsets.only(right: 5, bottom: 5),
                              decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(10)),
                              child: DottedBorder(
                                color: ColorUtils.primaryColor,
                                borderType: BorderType.RRect,
                                radius: const Radius.circular(12),
                                padding: const EdgeInsets.all(8),
                                strokeWidth: 5,
                                stackFit: StackFit.loose,
                                //dashPattern: [6, 3, 2, 3],
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: bounce.Bounce(
                                            duration: const Duration(
                                                milliseconds: 100),
                                            onPressed: () {
                                              // showAnimatedDialog(
                                              //   context: context,
                                              //   barrierDismissible: true,
                                              //   builder: (BuildContext context) {
                                              //     return const CartItemWidget();
                                              //   },
                                              //   animationType: DialogTransitionType.slideFromTopFade,
                                              //   curve: Curves.fastOutSlowIn,
                                              //   duration: const Duration(seconds: 1),
                                              // );
                                            },
                                            child: Card(
                                                child: Container(
                                                    padding:
                                                        const EdgeInsets.all(4),
                                                    child: Image.asset(
                                                      AssetUtils.cartPng,
                                                      height: 72,
                                                    ))),
                                          ),
                                        ),
                                        horizontalSpace(20),
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            height: 80,
                                            child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      ColorUtils.colorWhite,
                                                  foregroundColor:
                                                      ColorUtils.colorWhite,
                                                ),
                                                onPressed: () {},
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        ProText(
                                                          "Click Me",
                                                          style: StyleUtils
                                                              .t700_20
                                                              .copyWith(
                                                                  color: ColorUtils
                                                                      .primaryColor),
                                                        ),
                                                        verticalSpace(4),
                                                        ProText(
                                                          "To place your order",
                                                          style: StyleUtils
                                                              .t500_14
                                                              .copyWith(
                                                                  color: ColorUtils
                                                                      .colorBlack),
                                                        ),
                                                      ],
                                                    ),
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        ProText(
                                                          "Total Pay",
                                                          style: StyleUtils
                                                              .t500_14
                                                              .copyWith(
                                                                  color: ColorUtils
                                                                      .colorBlack),
                                                        ),
                                                        verticalSpace(4),
                                                        ProText(
                                                          "\$200.00",
                                                          style: StyleUtils
                                                              .t700_18
                                                              .copyWith(
                                                                  color: ColorUtils
                                                                      .colorGreen),
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                )),
                                          ),
                                        )
                                      ],
                                    ),
                                    verticalSpace(5),
                                    ProText(
                                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book",
                                      style: StyleUtils.t400_12.copyWith(
                                          color: ColorUtils.colorWhite),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      )
                  )
                ],
              ),
            )
          ],
        );
      }),
    );
  }
}
