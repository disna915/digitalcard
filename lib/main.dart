import 'dart:io';

import 'package:digital_signature/responsive/responsive.dart';
import 'package:digital_signature/shared/controllers/theme_controller.dart';
import 'package:digital_signature/shared/dependency_injection/dependency_injection.dart';
import 'package:digital_signature/utils/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'config/color.dart';
import 'config/routes.dart';
import 'core/auth/login/view/login.dart';
import 'core/auth/login/view/otp_screen.dart';
import 'core/auth/login/view/select_role.dart';
import 'features/company/views/homescreen.dart';
import 'features/employee/views/fill_the_form.dart';
import 'features/employee/views/homescreen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  HttpOverrides.global = MyHttpOverrides();
  DependencyInjection.init();

  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.dark
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.yellow
    ..backgroundColor = Colors.green
    ..indicatorColor = Colors.yellow
    ..textColor = Colors.yellow
    ..userInteractions = false
    ..dismissOnTap = false;

  runApp(const MyApp());
}
// Utility
DateTime currentTime() => DateTime.now();
var logger = Logger(printer: PrettyPrinter());
Future<String> _determineInitialRoute() async {
  final loggedIn = await AuthService.isLoggedIn();
  final userType = await AuthService.loggedUserType();
  print("werrrrr"+loggedIn.toString());
  print("werrrrr"+userType.toString());

  if (loggedIn == true) {
    switch (userType) {
      case "2":
        return '/company_home_screen';
      case "4":
        return '/homeScreen';
      case "3":
        return '/homeScreen';
    }
  }
  return '/loginScreen';
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColor.primary,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.light,
    ));



        return FutureBuilder(
            future: _determineInitialRoute(),
          builder: (context,snapshot) {
            if (!snapshot.hasData) {
              return const MaterialApp(
                home: Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                ),
              );
            }
            return LayoutBuilder(
              builder: (contextTwo, constraints) {
                return OrientationBuilder(
                  builder: (contextThree, orientation) {
                    Responsive().init(constraints, orientation);

                    return GetBuilder<ThemeController>(
                      init: ThemeController(),
                      builder: (controller) {
                        return GetMaterialApp(
                          title: 'Traveller App',
                          debugShowCheckedModeBanner: false,
                          builder: EasyLoading.init(),
                          navigatorKey: Routes.key,
                          //initialRoute: "/otpScreen",
                          initialRoute: snapshot.data,// FIXED
                          theme: ThemeData(
                            primaryColor: AppColor.primary,
                            textTheme: GoogleFonts.poppinsTextTheme(
                              Theme.of(context).textTheme,
                            ),
                            scaffoldBackgroundColor: AppColor.white,
                          ),

                          // ALL ROUTES (AS YOU PROVIDED)
                          getPages: [
                             GetPage(name: '/loginScreen', page: () => LoginScreen()),
                             GetPage(name: '/homeScreen', page: () => HomeScreen()),
                             GetPage(name: '/company_home_screen', page: () => CompanyHomeScreen()),
                             GetPage(name: '/selectRole', page: () => SelectRole()),
                             GetPage(name: '/otpScreen', page: () => OtpScreen()),
                             GetPage(name: '/fillForm', page: () => FillFormScreen()),

                          ],
                        );
                      },
                    );
                  },
                );
              },
            );
          }
        );

  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

