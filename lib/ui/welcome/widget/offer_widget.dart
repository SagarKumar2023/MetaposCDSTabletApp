import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:marquee/marquee.dart';
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';


class OfferWidget extends StatelessWidget {
  const OfferWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: ColorUtils.colorBlack,
          padding: const EdgeInsets.fromLTRB(10,5,10,5),
          child: Row(
            children: [
              Lottie.asset(AssetUtils.newJson,height: 50),
              // ProText("Trending\nMeals",style: StyleUtils.t700_16.copyWith(color: Colors.white),textAlign: TextAlign.center,),
              Container(
                color: ColorUtils.primaryColor,
                margin: const EdgeInsets.only(left: 10,right: 10),
                height: 40,
                width: 2,
              ),
              Expanded(child: Container(
                height: 45,
                child: Marquee(
                  text: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen bookLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book",
                  style: GoogleFonts.roboto(
                      textStyle: StyleUtils.t500_14.copyWith(color: ColorUtils.goldenColor)
                  ),
                  scrollAxis: Axis.horizontal,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  blankSpace: 20.0,
                  velocity: 20.0,
                  pauseAfterRound: Duration(seconds: 1),
                  startPadding: 0.0,
                  accelerationDuration: Duration(seconds: 1),
                  accelerationCurve: Curves.linear,
                  decelerationDuration: Duration(milliseconds: 500),
                  decelerationCurve: Curves.easeOut,
                ),
              ))
            ],
          ),
        )
      ],
    );
  }
}
