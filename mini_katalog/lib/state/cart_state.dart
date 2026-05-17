import 'package:flutter/material.dart';

class CartState extends InheritedWidget {
  final int itemCount;
  final VoidCallback addItem;

  const CartState({
    super.key,
    required this.itemCount,
    required this.addItem,
    required super.child,
  });

  static CartState of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<CartState>();
    assert(result != null, 'CartState bulunamadı');
    return result!;
  }

  @override
  bool updateShouldNotify(CartState oldWidget) {
    return oldWidget.itemCount != itemCount;
  }
}
