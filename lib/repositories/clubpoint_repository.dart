import 'dart:convert';

import 'package:softtech_it/app_config.dart';
import 'package:softtech_it/data_model/clubpoint_response.dart';
import 'package:softtech_it/data_model/clubpoint_to_wallet_response.dart';
import 'package:softtech_it/helpers/shared_value_helper.dart';
import 'package:softtech_it/middlewares/banned_user.dart';
import 'package:softtech_it/repositories/api-request.dart';

class ClubpointRepository {
  Future<dynamic> getClubPointListResponse({page = 1}) async {
    String url = ("${AppConfig.BASE_URL}/clubpoint/get-list?page=$page");

    final response = await ApiRequest.get(
        url: url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${access_token.$}",
          "App-Language": app_language.$!
        },
        middleware: BannedUser());
    return clubpointResponseFromJson(response.body);
  }

  Future<dynamic> getClubpointToWalletResponse(int? id) async {
    var post_body = jsonEncode({
      "id": "${id}",
    });
    String url = ("${AppConfig.BASE_URL}/clubpoint/convert-into-wallet");
    final response = await ApiRequest.post(
        url: url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${access_token.$}",
          "App-Language": app_language.$!
        },
        body: post_body,
        middleware: BannedUser());
    return clubpointToWalletResponseFromJson(response.body);
  }
}
