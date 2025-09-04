import 'package:softtech_it/app_config.dart';
import 'package:softtech_it/repositories/api-request.dart';
import 'package:softtech_it/data_model/language_list_response.dart';
import 'package:softtech_it/helpers/shared_value_helper.dart';

class LanguageRepository {
  Future<LanguageListResponse> getLanguageList() async {
    String url = ("${AppConfig.BASE_URL}/languages");
    final response = await ApiRequest.get(url: url, headers: {
      "App-Language": app_language.$!,
    });

    return languageListResponseFromJson(response.body);
  }
}
