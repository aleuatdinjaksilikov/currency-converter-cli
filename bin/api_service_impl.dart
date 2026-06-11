import 'api_service.dart';
import 'currency_model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiServiceImpl extends ApiService {
  @override
  Future<List<CurrencyModel>> getDataFromInternet() async {
    Uri baseUrl = Uri.parse("https://cbu.uz/uz/arkhiv-kursov-valyut/json/");
    var response = await http.get(baseUrl);

    List data = jsonDecode(response.body);

    final List<CurrencyModel> currencies = (data)
        .map((currency) => CurrencyModel.fromJson(currency))
        .toList();
    return currencies;
  }
}