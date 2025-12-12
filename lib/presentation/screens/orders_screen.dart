import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:testtt/core/theme/colors_manager.dart';
import 'package:testtt/core/theme/text_styles.dart';
import 'package:testtt/core/utils/price_formatter.dart';
import 'package:testtt/presentation/widgets/empty_state_widget.dart';
import 'package:testtt/presentation/widgets/order_item_card.dart';
import 'package:testtt/providers/cart_provider.dart';

/// Orders Screen
/// Displays order history and current cart items
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.whitecolor,
      appBar: AppBar(
        backgroundColor: ColorsManager.whitecolor,
        elevation: 0,
        title: Text(
          'Orders',
          style: TextStyles.heading2.copyWith(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: false,
      ),
      body: Consumer<CartProvider>(
        builder: (context, cartProvider, _) {
          if (cartProvider.isEmpty) {
            return EmptyStateWidget(
              hasSearch: false,
              hasFilter: false,
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                  itemCount: cartProvider.items.length,
                  itemBuilder: (context, index) {
                    final item = cartProvider.items[index];
                    return OrderItemCard(
                      item: item,
                      onRemove: () {
                        cartProvider.removeFromCart(item.id, item.size);
                      },
                    );
                  },
                ),
              ),
              // Total Section
              Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: ColorsManager.whitecolor,
                  boxShadow: [
                    BoxShadow(
                      color: ColorsManager.blackcolor.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: TextStyles.heading2.copyWith(
                          fontSize: 20.sp,
                        ),
                      ),
                      Text(
                        PriceFormatter.formatPriceCAD(cartProvider.total),
                        style: TextStyles.heading1.copyWith(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: ColorsManager.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}


