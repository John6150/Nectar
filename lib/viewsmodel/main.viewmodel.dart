import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test/utils/app_brand.dart';
import 'package:test/utils/variables.dart';
import 'package:test/views/cart.view.dart';
import 'package:test/views/search.view.dart';
import 'package:test/views/search_result.view.dart';
import 'package:test/views/shop.view.dart';

class MainProvider extends StateNotifier {
  MainProvider(super.state);
  List ar = [];

  void addToCart(e, ref) {
    // List cart = ref.watch(cartProductProvider);
    // for (var element in cart) {
      
      // if (element == e) {
      //   print(ref.watch(cartProductProvider).indexOf(element));
      // } else {
        ref.read(cartProductProvider.notifier).state.add(e);
      // }
    // }
  }
}

final mainServiceProvider = StateNotifierProvider<MainProvider, dynamic>((ref) {
  return MainProvider(ref);
});

class MainViewModel {
  static Color menuSelected(index) {
    if (index == menuIndex) {
      return NColors.primary;
    } else {
      return NColors.black;
    }
  }

  static Widget screen(scrn) {
    switch (scrn) {
      case 0:
        return Shop();
      // break;
      case 1:
        return SearchScreen();
      case 2:
        return CartScreen();
      default:
        return Container();
    }
  }

  static bool showAppBar(scrn) {
    if (scrn == 0 || scrn == 2) {
      return true;
    } else {
      return false;
    }
  }
}
