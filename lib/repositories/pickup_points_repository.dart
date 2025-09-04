import 'package:softtech_it/app_config.dart';
import 'package:softtech_it/data_model/pickup_points_response.dart';
import 'package:softtech_it/repositories/api-request.dart';

class PickupPointRepository {
  Future<PickupPointListResponse> getPickupPointListResponse() async {
    String url = ('${AppConfig.BASE_URL}/pickup-list');

    final response = await ApiRequest.get(url: url);

    return pickupPointListResponseFromJson(response.body);
  }
}
