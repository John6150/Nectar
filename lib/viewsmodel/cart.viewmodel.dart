import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test/utils/variables.dart';

class CartProvider extends StateNotifier {
  CartProvider(super.state);
  @override
  void dispose() {
    // clean up resources here
    super.dispose();
  }
}

var cartServiceProvider =
    StateNotifierProvider.autoDispose<CartProvider, dynamic>((ref) {
      ref.onDispose(() {
        ref.read(counterProvider.notifier).state = 1;
        ref.read(favouriteProvider.notifier).state = false;
      });
      return CartProvider(ref);
    });

class Cart {
  static double calc(ref) {
    List res = ref.watch(cartProductProvider);
    print(res);
    for (var element in res) {}
    return 0;
  }

  List delete(List items, redItem) {
    items.remove(redItem);
    return [];
  }

  static void calcPrice(List cart, WidgetRef ref) {
    double total = 0.0;
    print(cart);
    for (var element in cart) {
      total +=
          element.units * double.parse(element.price.toString().substring(1));
    }
    ref.read(cartPriceProvider.notifier).state = total;
    // return total;
  }

  static void rmvCartItem(WidgetRef ref, item) {
    final oldList = ref.watch(cartProductProvider);

    final newList =
        oldList.where((el) => el.productId != item.productId).toList();

    ref.read(cartProductProvider.notifier).state = newList;

    Cart.calcPrice(newList, ref);
  }
}
