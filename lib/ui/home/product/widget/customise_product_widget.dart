import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart' as bounce;
import 'package:metaposcdstabletapp/constants/components/pro_text.dart';
import 'package:metaposcdstabletapp/utils/app_utils.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/style_utils.dart';

class CustomiseProductWidget extends StatefulWidget {
  const CustomiseProductWidget({Key? key}) : super(key: key);

  @override
  State<CustomiseProductWidget> createState() => _CustomiseProductWidgetState();
}

class _CustomiseProductWidgetState extends State<CustomiseProductWidget> {
  List<int> selectedAddOns = [];
  List<int> selectedRemoves = [];
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ColorUtils.colorWhite.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 16,
      child: Container(
        width: MediaQuery.of(context).size.width/1.5,
        height: MediaQuery.of(context).size.height/1.1,

        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: ListView(
                  //crossAxisAlignment: CrossAxisAlignment.start,
                  shrinkWrap: true,
                  children: [
                    Row(
                      children: [
                        Expanded(child: ProText('Customize',style: StyleUtils.t700_24.copyWith(color: ColorUtils.colorBlack),textAlign: TextAlign.center,)),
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

                    const Divider(),
                    Container(
                      padding: const EdgeInsets.only(left: 6,right: 6,bottom: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProText('Add Ingredients:',style: StyleUtils.t700_18.copyWith(color: ColorUtils.primaryColor),textAlign: TextAlign.center,),
                          verticalSpace(10),
                          GridView.builder(
                            itemCount: 10,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                              childAspectRatio: 1.7,
                              crossAxisSpacing: 6,
                              mainAxisSpacing: 6
                            ),
                            itemBuilder: (BuildContext context, int index) {
                            return bounce.Bounce(
                              duration: const Duration(milliseconds: 100),
                              onPressed: (){
                                if(selectedAddOns.contains(index)){
                                  selectedAddOns.remove(index);
                                }else{
                                  selectedAddOns.add(index);
                                }

                                setState(() {

                                });
                              },
                              child: SlideInDown(
                                duration: const Duration(milliseconds: 1000),
                                child: Card(
                                  color: ColorUtils.colorWhite,
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      border:Border.all(color: selectedAddOns.contains(index)?ColorUtils.colorGreen:ColorUtils.colorWhite,width: 2),
                                      borderRadius: BorderRadius.circular(4)
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        ProText('Extra Cheese',style: StyleUtils.t600_16.copyWith(color: ColorUtils.colorBlack),textAlign: TextAlign.center,),
                                        const Divider(),
                                        selectedAddOns.contains(index)?Row(
                                          children: [
                                            ProText('+\$02.00',style: StyleUtils.t700_14.copyWith(color: ColorUtils.colorGreen),textAlign: TextAlign.center,),

                                            horizontalSpace(6),
                                            Expanded(
                                              child: Card(
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    const Card(
                                                      color: ColorUtils.colorGreen,
                                                        child: Icon(Icons.add_circle_outline,color: ColorUtils.colorWhite)),
                                                    ProText('1',style: StyleUtils.t600_16.copyWith(color: ColorUtils.colorBlack),textAlign: TextAlign.center,),
                                                    const Card(
                                                        color: ColorUtils.errorColor,
                                                        child: Icon(Icons.remove_circle_outline,color: ColorUtils.colorWhite,))
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        ):ProText('+\$02.00',style: StyleUtils.t700_18.copyWith(color: ColorUtils.colorGreen),textAlign: TextAlign.center,),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },

                          ),
                          const Divider(),
                          ProText('Remove Ingredients:',style: StyleUtils.t700_18.copyWith(color: ColorUtils.primaryColor),textAlign: TextAlign.center,),
                          verticalSpace(10),
                          GridView.builder(
                            itemCount: 10,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                childAspectRatio: 1.7,
                                crossAxisSpacing: 6,
                                mainAxisSpacing: 6
                            ),
                            itemBuilder: (BuildContext context, int index) {
                              return bounce.Bounce(
                                duration: const Duration(milliseconds: 100),
                                onPressed: (){
                                  if(selectedRemoves.contains(index)){
                                    selectedRemoves.remove(index);
                                  }else{
                                    selectedRemoves.add(index);
                                  }

                                  setState(() {

                                  });
                                },
                                child: SlideInDown(
                                  duration: const Duration(milliseconds: 1000),
                                  child: Card(
                                    color: ColorUtils.colorWhite,
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                          border:Border.all(color: selectedRemoves.contains(index)?ColorUtils.primaryColor:ColorUtils.colorWhite,width: 2),
                                          borderRadius: BorderRadius.circular(4)
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          ProText('Extra Cheese',style: StyleUtils.t600_16.copyWith(color: ColorUtils.colorBlack),textAlign: TextAlign.center,),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },

                          ),
                        ],
                      ),
                    )

                  ],
                ),
              ),
            ),
            
            Container(
              margin: const EdgeInsets.only(left: 8,right: 8,bottom: 8),
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorUtils.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
                  onPressed: (){
                  Navigator.pop(context,true);
                  }, child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ProText("Add to Cart",style: StyleUtils.t700_18.copyWith(color: ColorUtils.colorWhite),),
                  ProText("\$20.00",style: StyleUtils.t700_18.copyWith(color: ColorUtils.colorWhite),),
                ],
              )),
            )
          ],
        ),
      ),
    );
  }
}
