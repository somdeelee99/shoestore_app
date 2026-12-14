import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/services/checkout_service.dart';
import '../../../../data/models/order_model.dart';

class OrderSuccessController extends GetxController {
  final Rxn<OrderModel> order = Rxn<OrderModel>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is OrderModel) {
      order.value = args;
      // onInit runs while this route is being built, so mutating the shared
      // CheckoutService here would mark still-mounted Obx widgets (e.g. the
      // review page during the transition) dirty mid-build, throwing
      // "setState() or markNeedsBuild() called during build".
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!isClosed) Get.find<CheckoutService>().reset();
      });
    }
  }

  void trackOrder() {
    if (order.value == null) return;
    Get.offAllNamed(AppRoutes.main);
    Get.toNamed(AppRoutes.orderTracking, arguments: order.value!.id);
  }

  void backHome() => Get.offAllNamed(AppRoutes.main);

  void viewOrders() => Get.offAllNamed(AppRoutes.orders);
}
