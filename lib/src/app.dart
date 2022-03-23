import 'package:beauty_salon/src/provider/genral/aboutProvider.dart';
import 'package:beauty_salon/src/splach_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../main.dart';
import 'Helpers/connectivity_service.dart';
import 'Repository/networkUtlis.dart';
import 'provider/auth/authProvider.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //   statusBarColor:backgroundColor,
    //   statusBarBrightness: Brightness.dark,
    // ));
    return Sizer(
      builder: (context, orientation, deviceType) => MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => NetworkUtil()),
          ChangeNotifierProvider(create: (_) => AboutProvider()),
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          StreamProvider<ConnectivityStatus>(
              create: (_) =>
              ConnectivityService().connectionStatusController.stream,
              initialData: null),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: '',
          navigatorKey: navigator,
          theme: ThemeData(
              fontFamily: "din-next-lt-w23-medium",
              textTheme: const TextTheme(
                  headline1: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                  headline2:
                      TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  bodyText1: TextStyle(fontSize: 10, color: Colors.grey),
                  bodyText2: TextStyle(fontSize: 10, color: Colors.black))),
          home: SplashPage(),
        ),
      ),
    );
  }
}
