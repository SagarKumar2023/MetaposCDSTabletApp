import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:metaposcdstabletapp/provider/main_provider.dart';
import 'package:metaposcdstabletapp/provider/product_provider.dart';
import 'package:metaposcdstabletapp/provider/theme_provider.dart';
import 'package:metaposcdstabletapp/utils/color_utils.dart';
import 'package:metaposcdstabletapp/utils/prefrence/shared_preferences.dart';
import 'package:metaposcdstabletapp/utils/routes/routes.dart';
import 'package:metaposcdstabletapp/utils/routes/routes_name.dart';
import 'package:metaposcdstabletapp/utils/utils.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp());
}


class MyApp extends StatefulWidget {
  MyApp({Key? key}) : super(key: key);


  @override
  _MyappState createState() =>  _MyappState();
}
class _MyappState extends State<MyApp>{

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _init();
  }


  _init() async{
    await Prefs.init();
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Utils.hideKeyBoard();
      },
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => DarkThemeProvider()),
          ChangeNotifierProvider(create: (_) => MainProvider()),
          ChangeNotifierProvider(create: (_) => ProductProvider()),
        ],
        child: Builder(
            builder: (context) {
              SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
                systemNavigationBarColor: ColorUtils.backgroundColor,
                statusBarColor: ColorUtils.backgroundColor,
                statusBarIconBrightness: Brightness.dark,
                systemNavigationBarIconBrightness: Brightness.dark,
              ));
              return MaterialApp(
                title: 'CDS',
                debugShowCheckedModeBanner: false,
                themeMode: Provider.of<DarkThemeProvider>(context,listen: false).darkTheme ? ThemeMode.dark: ThemeMode.light,
                initialRoute:RoutesName.welcome,
                onGenerateRoute: Routes.generateRoute,
              );
            }
        ),
      ),
    );
  }
}