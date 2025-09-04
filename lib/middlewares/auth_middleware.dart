import 'package:softtech_it/helpers/main_helpers.dart';
import 'package:softtech_it/middlewares/route_middleware.dart';
import 'package:softtech_it/screens/auth/login.dart';
import 'package:flutter/cupertino.dart';

class AuthMiddleware extends RouteMiddleware {
  Widget _goto;

  AuthMiddleware(this._goto);

  @override
  Widget next() {
    if (!userIsLogedIn) {
      return Login();
    }
    return _goto;
  }
}
