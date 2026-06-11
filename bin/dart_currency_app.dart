import 'dart:convert';
import 'currency_model.dart';
import 'package:http/http.dart' as http;
import 'api_service.dart';
import 'api_service_impl.dart';

void main(List<String> arguments) async {
  if (arguments.isEmpty) {
    print("Нет аргументов");
    return;
  }

  if (arguments.length != 3) {
    return;
  }

  var amount = double.tryParse(arguments[0]);
  if (amount == null) {
    print("Неккоректный формат чисел");
    return;
  }
  var fromCurrency = arguments[1].toUpperCase();
  var toCurrency = arguments[2].toUpperCase();

  final api = await ApiServiceImpl().getDataFromInternet();
  try {
    final result = await calculate(api, amount, fromCurrency, toCurrency);
    print(result);
  } catch (e) {
    print(e);
  }
}

Future<double> calculate(
  List<CurrencyModel> list,
  double amount,
  String from,
  String to,
) async {
  final fromCurrency = list.firstWhere((currency) => currency.ccy == from,orElse: () => throw Exception('Валюта $from не найдена'));
  final toCurrency = list.firstWhere((currency) => currency.ccy == to,orElse: () => throw Exception('Валюта $to не найдена'));

  String? fromValue = fromCurrency.rate;
  String? toValue = toCurrency.rate;
  double returnValue = 0;

  if (fromValue!= null && toValue!= null) {
    returnValue = amount * double.parse(fromValue) / double.parse(toValue);
  }

  return returnValue;
}
