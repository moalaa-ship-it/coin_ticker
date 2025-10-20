import 'package:bicoin_ticker_last/card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'coin_data.dart';
import 'dart:io' show Platform;
import 'package:flutter_screenutil/flutter_screenutil.dart';

CoinData coinData = CoinData();

class PriceScreen extends StatefulWidget {
  const PriceScreen({super.key});
  @override
  @override
  State<PriceScreen> createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  String selectedCurrency = 'USD';
  double? ethRate;
  double? btcRate;
  double? ltcRate;

  void getRate() async {
    setState(() {
      btcRate = null;
      ethRate = null;
      ltcRate = null;
    });
    double? fetchedBtcRate = await coinData.getData('BTC', selectedCurrency);
    double? fetcheEthRate = await coinData.getData('ETH', selectedCurrency);
    double? fetchedLtcRate = await coinData.getData("LTC", selectedCurrency);
    setState(() {
      btcRate = fetchedBtcRate;
      ethRate = fetcheEthRate;
      ltcRate = fetchedLtcRate;
    });
  }

  @override
  void initState() {
    getRate();
    super.initState();
  }
  // android theme
  DropdownButton<String> getDropDownItemsAndroid() {
    List<DropdownMenuItem<String>> dropDownItems = [];
    for (String currency in currenciesList) {
      var newItem = DropdownMenuItem(
        value: currency,
        child: Text(
          currency,
          style: TextStyle(color: Colors.black, fontSize: 16.sp),
        ),
      );
      dropDownItems.add(newItem);
    }
    return DropdownButton(
      iconEnabledColor: Colors.black,
      dropdownColor: Colors.yellow,
      iconDisabledColor: Colors.black,
      value: selectedCurrency,
      items: dropDownItems,
      onChanged: (value) {
        setState(() {
          selectedCurrency = value!;
        });
        getRate();
      },
    );
  }

  // ios theme
  CupertinoPicker getDropDownItemsIOS() {
    List<Text> dropDownItems = [];
    for (String currency in currenciesList) {
      dropDownItems.add(
        Text(
          currency,
          style: TextStyle(color: Colors.black, fontSize: 16.sp),
        ),
      );
    }
    return CupertinoPicker(
      scrollController: FixedExtentScrollController(initialItem: 2),
      itemExtent: 35.h,
      onSelectedItemChanged: (value) {
        setState(() {
          selectedCurrency = currenciesList[value];
        });
        getRate();
      },
      children: dropDownItems,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(FontAwesomeIcons.bitcoin, color: Colors.yellow, size: 25.sp),
              SizedBox(width: 10.w),
              Text(
                'Coin Ticker',
                style: GoogleFonts.jersey15(
                  fontWeight: FontWeight.bold,
                  fontSize: 28.sp,
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.black,
        shadowColor: Colors.white,
        elevation: 1,
        surfaceTintColor: Colors.black,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(),
          NewCard(
            coin: 'BTC',
            rate: btcRate,
            selectedCurrency: selectedCurrency,
          ),
          NewCard(
            coin: 'ETH',
            rate: ethRate,
            selectedCurrency: selectedCurrency,
          ),
          NewCard(
            coin: 'LTC',
            rate: ltcRate,
            selectedCurrency: selectedCurrency,
          ),
          Container(
            height: 100.h,
            alignment: Alignment.center,
            padding: EdgeInsets.only(bottom: 25.h),
            color: Colors.yellowAccent,
            child: Platform.isIOS
                ? getDropDownItemsIOS()
                : getDropDownItemsAndroid(),
          ),
        ],
      ),
    );
  }
}
