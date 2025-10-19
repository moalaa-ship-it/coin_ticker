import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewCard extends StatelessWidget {
  final String coin;
  final double? rate;
  final String selectedCurrency;

  const NewCard({
    Key? key,
    required this.coin,
    required this.rate,
    required this.selectedCurrency,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.yellowAccent,
      shadowColor: Colors.white,
      elevation: 5.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      margin: EdgeInsets.fromLTRB(18.w, 16.h, 18.w, 0),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 25.w),
        child: Text(
          '1 $coin = ${rate != null ? rate!.toStringAsFixed(2) : 'Loading...'} $selectedCurrency',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20.sp,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
