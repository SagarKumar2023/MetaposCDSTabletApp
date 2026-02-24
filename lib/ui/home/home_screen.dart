import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/ui/home/widgets/discover_widget.dart';
import 'package:metaposcdstabletapp/ui/home/widgets/new_product_widget.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:metaposcdstabletapp/utils/asset_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SlideInUp(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            verticalSpace(50),
            Container(
                margin: const EdgeInsets.only(right: 5),
                child: Image.asset(AssetUtils.offerJpeg,)),
            verticalSpace(20),
            const DiscoverWidget(),
            verticalSpace(20),
            Container(
              margin: const EdgeInsets.only(right: 5),
                child: Image.asset(AssetUtils.offer1Jpg)),
            verticalSpace(20),
            NewProductWidget()
          ],
        ),
      ),
    );
  }
}
