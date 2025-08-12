// ignore_for_file: curly_braces_in_flow_control_structures

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test/models/product.model.dart';
import 'package:test/utils/app_brand.dart';
import 'package:test/utils/variables.dart';
import 'package:test/viewsmodel/main.viewmodel.dart';

class ProductDetailsProvider extends StateNotifier {
  ProductDetailsProvider(super.state);
}

var productServiceProvider =
    StateNotifierProvider.autoDispose<ProductDetailsProvider, dynamic>((ref) {
      ref.onDispose(() {
        ref.read(counterProvider.notifier).state = 1;
        ref.read(favouriteProvider.notifier).state = false;
      });
      return ProductDetailsProvider(ref);
    });

class ProductDetails {
  void inc(WidgetRef ref) {
    prodUnit.text = (ref.read(counterProvider.notifier).state += 1).toString();
  }

  void dec(WidgetRef ref) {
    int unit = ref.watch(counterProvider);
    if (unit != 1) {
      prodUnit.text =
          (ref.read(counterProvider.notifier).state -= 1).toString();
    }
  }

  List<Widget> starRating(rating) {
    List<Widget> stars = [];
    for (int x = 0; x < (double.parse('$rating')).toInt(); x++) {
      stars.add(Icon(Icons.star_rounded, color: NColors.starRate, size: 12.sp));
    }
    if (double.parse('$rating') - (double.parse('$rating')).toInt() == 0.5) {
      stars.add(
        Icon(Icons.star_half_rounded, color: NColors.starRate, size: 10.sp),
      );
    } else if (double.parse('$rating') - (double.parse('$rating')).toInt() >=
        0.5)
      stars.add(
        Image.asset(
          'lib/asset/images/quarterstar.png',
          width: 10.sp,
          color: NColors.starRate,
        ),
      );
    else if (double.parse('$rating') - (double.parse('$rating')).toInt() <=
            0.5 &&
        double.parse('$rating') - (double.parse('$rating')).toInt() != 0)
      stars.add(
        Image.asset(
          'lib/asset/images/onethird_star.png',
          color: NColors.starRate,
          width: 10.sp,
        ),
      );
    else if (double.parse('$rating') == 0)
      for (int x = 5; x > ((double.parse('$rating')).toInt()); x--) {
        stars.add(
          Icon(
            Icons.star_outline_rounded,
            color: NColors.starRate,
            size: 10.sp,
          ),
        );
      }
    if (double.parse('$rating') <= 4 && double.parse('$rating') != 0)
      for (int x = 0; x < (5 - double.parse('$rating')).toInt(); x++) {
        stars.add(
          Icon(
            Icons.star_outline_rounded,
            color: NColors.starRate,
            size: 10.sp,
          ),
        );
      }

    return stars;
  }

  void favourite(ref) {
    ref.read(favouriteProvider.notifier).state = !ref.watch(favouriteProvider);
  }

  void addToCart(ref, e) {
    List newList = [];
    for (var element in ref.watch(cartProductProvider)) {
      newList.add(element.toJson());
    }
    if (newList.isEmpty) {
      ref.read(mainServiceProvider.notifier).addToCart(e, ref);
    } else {
      // Check whether to add to the unit or not
      if (newList.firstWhere(
            (ell) => ell['name'] == e.title,
            orElse: () => null,
          ) !=
          null) {
        e.units =
            newList.firstWhere(
                  (ell) => ell['name'] == e.title,
                  orElse: () => null,
                )['units'] +=
                e.units;
        ref.read(cartProductProvider.notifier).state = [];
        for (var x in newList) {
          ref.read(cartProductProvider.notifier).state.add(CartProd.fromMap(x));
        }
      } else {
        // Create a new cart item entirely
        ref.read(mainServiceProvider.notifier).addToCart(e, ref);
      }
    }
  }
}
