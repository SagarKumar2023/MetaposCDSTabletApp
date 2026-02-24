

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:metaposcdstabletapp/ui/home/product/widget/variant_widget.dart';
import 'package:metaposcdstabletapp/ui/main_screen/main_screen.dart';
import 'package:metaposcdstabletapp/ui/welcome/welcome_screen.dart';
import 'package:metaposcdstabletapp/utils/routes/routes_name.dart';

class Routes {

  static Route<dynamic>  generateRoute(RouteSettings settings){


    switch(settings.name){
      case RoutesName.welcome:
        return MaterialPageRoute(builder: (BuildContext context) =>  const WelcomeScreen());

      case RoutesName.home:
        return MaterialPageRoute(builder: (BuildContext context) =>  const MainScreen());

      case RoutesName.variantView:
        return MaterialPageRoute(builder: (BuildContext context) =>  const VaraintWidget());

      default:
        return MaterialPageRoute(builder: (_){
          return const Scaffold(
            body: Center(
              child: Text('No route defined'),
            ),
          );
        });

    }
  }
}