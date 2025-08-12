import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test/models/product.model.dart';
import 'package:test/utils/variables.dart';
import 'package:test/viewsmodel/main.viewmodel.dart';

class ShopProvider extends StateNotifier {
  ShopProvider(super.state);
}

var shopServiceProvider = StateNotifierProvider<ShopProvider, dynamic>((ref) {
  return ShopProvider(ref);
});

class Shop {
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
                1;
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
