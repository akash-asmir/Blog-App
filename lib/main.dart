
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:ui_api_project/Auth_reg_login_provider/Auth_Provider.dart';
import 'package:ui_api_project/get_api_setvices/provider_getdata.dart';
import 'package:ui_api_project/screens_page/primary_screen.dart';

void main() {
  runApp(
    MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_)=> ProductProvider()),
          ChangeNotifierProvider(create: (_)=>AuthProvider()),
        ],
        child :const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: PrimaryScreen(),
        );
      },
    );
  }
}

// void fetchData() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   final api = ApiServices();
//   await api.fetchData();
//   runApp(const MyApp());
// }
