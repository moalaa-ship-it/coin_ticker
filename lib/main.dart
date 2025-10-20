import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'price_screen.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // screenUtil
      designSize: const Size(390, 844), // size of my iphone 14
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark().copyWith(
            scrollbarTheme: ScrollbarThemeData(
              thumbColor: WidgetStateProperty.all(const Color(0xFF4F2000)),
            ),
            primaryColor: Colors.lightBlue,
            scaffoldBackgroundColor: Colors.black,
          ),
          home: child,
        );
      },
      child: PriceScreen(),
    );
  }
}
