import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:marquee/marquee.dart';
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/ui/welcome/widget/offer_widget.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/routes/routes_name.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: ColorUtils.colorWhite.withOpacity(0.9),
      body: SlideInUp(
        child: Column(
          children: [
            Expanded(child: Image.asset(AssetUtils.homeBannerJpeg,width: screenWidth(context),fit: BoxFit.fitWidth,)),
             Expanded(child: Column(
              children: [
                const OfferWidget(),
                Row(
                  children: [
                    Card(
                      elevation: 2,
                      child: Container(
                        padding: EdgeInsets.all(15),
                        child: Column(
                          children: [
                            ProText("Scan QRCode",style: StyleUtils.t700_18.copyWith(color: ColorUtils.primaryColor),),
                            ProText("To Order Online",style: StyleUtils.t500_12.copyWith(color: ColorUtils.colorBlack),),
                            verticalSpace(10),
                            Image.asset(AssetUtils.qrcodePng,height: 200,width: 200,),
                          ],
                        ),
                      ),
                    ),

                    Expanded(child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                      bounce.Bounce(
                        onPressed:(){
                          Navigator.pushNamed(context, RoutesName.home);
                        },
                        duration: Duration(milliseconds: 100),
                        child: Card(
                          child: Container(
                            height: 100,
                            width: 250,
                            alignment: Alignment.center,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ProText("Start Order",style: StyleUtils.t700_18.copyWith(color: ColorUtils.primaryColor),),
                                verticalSpace(5),
                                ProText("To get delicious cusines",style: StyleUtils.t500_12.copyWith(color: ColorUtils.colorBlack),),
                              ],
                            ),
                          ),
                        ),
                      ),

                        verticalSpace(5),
                        ProText("Powered by",style: StyleUtils.t500_12.copyWith(color: ColorUtils.colorBlack),),
                        Image.asset(AssetUtils.logoPng,height: 30,width: 100,),

                        Container(
                          margin: EdgeInsets.only(left: 5,right: 5,top: 5),
                            child: ProText("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen bookLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book",style: StyleUtils.t500_12.copyWith(color: ColorUtils.colorBlack),textAlign: TextAlign.center,)),
                    ],))
                  ],
                ),

                verticalSpace(10),
                Row(
                  children: [
                    horizontalSpace(10),
                    Expanded(child: Divider(color: ColorUtils.primaryColor,)),
                    horizontalSpace(10),
                    ProText("Download Our Application",style: StyleUtils.t700_18.copyWith(color: ColorUtils.colorBlack),),
                    horizontalSpace(10),
                    Expanded(child: Divider(color: ColorUtils.primaryColor)),
                    horizontalSpace(10),
                  ],
                ),

                verticalSpace(10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Container(
                      margin: const EdgeInsets.only(left: 20),
                        child: Image.asset(AssetUtils.logoPng,height: 80,width: 200,)),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Column(
                          children: [
                            Image.asset(AssetUtils.playstorePng,width: 100,),
                            Card(child: Container(
                                padding: EdgeInsets.all(5),
                                child: Image.asset(AssetUtils.qrcodePng,height: 90,width: 90,))),
                          ],
                        ),
                        horizontalSpace(30),
                        Column(
                          children: [
                            Image.asset(AssetUtils.playstorePng,width: 100,),
                            Card(child: Container(
                                padding: const EdgeInsets.all(5),
                                child: Image.asset(AssetUtils.qrcodePng,height: 90,width: 90,))),
                          ],
                        ),
                      ],
                    ),
                  ],
                )
              ],
            )),
          ],
        ),
      ),
    );
  }
}
