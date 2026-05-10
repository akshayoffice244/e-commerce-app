import 'package:e_store/modules/auth/bindings/auth_binding.dart';
import 'package:e_store/modules/auth/views/LoginView.dart';
import 'package:e_store/modules/auth/views/SignUp.dart';
import 'package:e_store/modules/home/bindings/home_binding.dart';
import 'package:e_store/modules/home/views/HomeView.dart';
import 'package:e_store/modules/home/views/ProductView.dart';
import 'package:get/get.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: _Paths.PRODUCT,
      page: () => const Productview(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignupView(),
      binding: AuthBinding(),
    )
  ];
}
