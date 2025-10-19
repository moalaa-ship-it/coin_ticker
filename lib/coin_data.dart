import 'package:http/http.dart' as http;
import 'dart:convert';

const List<String> currenciesList = [
  'AUD',
  'SGD',
  'USD',
  'BRL',
  'CAD',
  'CNY',
  'EUR',
  'GBP',
  'HKD',
  'IDR',
  'ILS',
  'INR',
  'JPY',
  'MXN',
  'NOK',
  'NZD',
  'PLN',
  'RON',
  'RUB',
  'SEK',
  'ZAR',
];

const List<String> cryptoList = ['BTC', 'ETH', 'LTC'];
const apiKey = '122c825a-535d-41f5-a2e4-fcc4ac90e6f3';

class CoinData {
  Future<double?> getData(String crypto , String selectedCurrency) async {
    http.Response response = await http.get(
      Uri.parse(
        'https://rest.coinapi.io/v1/exchangerate/$crypto/$selectedCurrency?apikey=$apiKey',
      ),
    );
    if(response.statusCode == 200){
      var decodedData = jsonDecode(response.body);
      double rate = decodedData ['rate'];
      return rate ;
    }else{
      Future.error('${response.statusCode} , error! ');
    }
  }
}
