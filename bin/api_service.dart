import 'currency_model.dart';

abstract class ApiService {

  Future<List<CurrencyModel>> getDataFromInternet();
}
