import 'package:flutter/material.dart';
import 'package:luminar_api/controller/add_productcontroller.dart';
import 'package:luminar_api/controller/home_controller.dart';
import 'package:luminar_api/controller/login_controller.dart';

import 'package:luminar_api/view/homescreen.dart';
import 'package:luminar_api/view/login_screen/loginscreen.dart';
import 'package:luminar_api/view/splash_screen/splash_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LoginController()),

        ChangeNotifierProvider(create: (context) => HomeController()),
        ChangeNotifierProvider(create: (context) => AddProductController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}
