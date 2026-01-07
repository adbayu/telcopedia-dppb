import 'package:flutter/material.dart';
import '../pages/dashboard.dart';
import '../pages/kelola_produk.dart';
import '../pages/kelola_user.dart';
import '../pages/kelola_voucher.dart';
import '../pages/login.dart';

class AppRoutes {
  static const dashboard = '/dashboard';
  static const login = '/login';
  static const kelolaProduk = '/kelolaProduk';
  static const kelolaUser = '/kelolaUser';
  static const kelolaVoucher = '/kelolaVoucher';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginPage(),
    dashboard: (context) => const Dashboard(),
    kelolaProduk: (context) => const KelolaProduk(),
    kelolaUser: (context) => const KelolaUserPage(),
    kelolaVoucher: (context) => const KelolaVoucherPage(),
  };
}
