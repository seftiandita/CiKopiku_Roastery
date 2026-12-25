import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../screens/cart/cart_screen.dart';
import '../theme/app_colors.dart';

class CartButton extends StatelessWidget {
  final Color? iconColor;
  final Color? badgeColor;

  const CartButton({super.key, this.iconColor, this.badgeColor});

  @override
  Widget build(BuildContext context) {
    final int count = context.watch<CartProvider>().totalItem;
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CartScreen()),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 22,
              color: iconColor ?? AppColors.espresso,
            ),
            if (count > 0)
              Positioned(
                top: 6,
                right: 5,
                child: Container(
                  constraints: const BoxConstraints(minWidth: 17, minHeight: 17),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: badgeColor ?? AppColors.caramel,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    count > 99 ? '99+' : '$count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class CartIconCircle extends StatelessWidget {
  const CartIconCircle({super.key});

  @override
  Widget build(BuildContext context) {
    final int count = context.watch<CartProvider>().totalItem;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.latte,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.shopping_bag_outlined, size: 16, color: AppColors.espresso),
          const SizedBox(width: 6),
          Text(
            '$count',
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: AppColors.espresso,
            ),
          ),
        ],
      ),
    );
  }
}
