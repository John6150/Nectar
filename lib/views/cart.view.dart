import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test/utils/app_brand.dart';
import 'package:test/utils/custom.widgets.dart';
import 'package:test/utils/variables.dart';
import 'package:test/viewsmodel/cart.viewmodel.dart';
import 'package:test/viewsmodel/main.viewmodel.dart';
import 'package:test/viewsmodel/product_details.viewmodel.dart';
import 'package:test/viewsmodel/shop.viewmodel.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future(() {
      Cart.calcPrice(ref.watch(cartProductProvider), ref);
    });
    // Cart.calc(ref);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    prodUnit = TextEditingController(text: '1');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(cartServiceProvider);
    ref.watch(mainServiceProvider);
    ref.watch(shopServiceProvider);
    ref.watch(productServiceProvider);
    ref.listen(cartProductProvider, (previous, next) {
      Cart.calcPrice(ref.watch(cartProductProvider), ref);
    });

    return SingleChildScrollView(
      child: Consumer(
        builder: (context, ref, child) {
          return ScreenUtilInit(
            minTextAdapt: true,
            designSize: Size(390, 844),
            splitScreenMode: true,
            builder: (context, child) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Center(
                    child: CustomText(
                      text: 'My Cart',
                      fWeight: FontWeight.w400,
                      fSize: 20.sp,
                      fFam: 'Gilroy--Bold',
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Divider(thickness: 0.5),
                  Padding(
                    padding: EdgeInsets.fromLTRB(20, 0, 20, 0),

                    child: Column(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height - 323,

                          child: SingleChildScrollView(
                            child: Consumer(
                              builder: (context, ref, child) {
                                return Column(
                                  children: [
                                    SizedBox(height: 20.h),
                                    ...ref
                                        .watch(cartProductProvider)
                                        .map((e) => CartItem(prod: e)),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 67,
                          child: CustomButtonTwo(
                            price:
                                '＄${ref.watch(cartPriceProvider).toStringAsFixed(2)}',
                            title: 'Go to Checkout',
                            action: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
