import 'package:expandable/expandable.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:test/utils/app_brand.dart';
import 'package:test/utils/custom.widgets.dart';
import 'package:test/models/product.model.dart' as ProdModel;
import 'package:test/utils/variables.dart';
import 'package:test/viewsmodel/cart.viewmodel.dart';
import 'package:test/viewsmodel/main.viewmodel.dart';
import 'package:test/viewsmodel/product_details.viewmodel.dart';
import 'package:test/viewsmodel/shop.viewmodel.dart';

class ProductScreen extends ConsumerStatefulWidget {
  final ProdModel.Product prod;
  const ProductScreen({super.key, required this.prod});

  @override
  ConsumerState<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends ConsumerState<ProductScreen> {
  final ProductDetails service = ProductDetails();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    // ref.read(counterProvider.notifier).state = 1;

    prodUnit.text = '1';
  }

  @override
  void initState() {
    // TODO: implement initState
    Future(() {
      ref.read(counterProvider.notifier).state = 1;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Map ress = widget.prod.toJson();
    ProdModel.CartProd newProd = ProdModel.CartProd.fromMap({
      'name': ress['name'],
      'price': ress['price'],
      'quantity': ress['quantity'],
      'description': ress['description'],
      'image': ress['image'],
      'nutrients': ress['nutrients'],
      'review': ress['review'],
      'productId': ress['productId'],
      'category': ress['category'],
      'brands': ress['brands'],
      'units': int.parse(prodUnit.text),
    });
    return Scaffold(
      appBar: AppBar(
        backgroundColor: NColors.grey,
        leading: IconButton(
          onPressed: context.pop,
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.ios_share_sharp)),
        ],
      ),
      body: Consumer(
        builder: (context, ref, child) {
          ref.watch(productServiceProvider);
          ref.watch(cartServiceProvider);
          ref.watch(mainServiceProvider);
          ref.watch(shopServiceProvider);

          return ScreenUtilInit(
            minTextAdapt: true,
            designSize: Size(390, 844),
            splitScreenMode: true,
            builder: (context, child) {
              return Container(
                width: double.infinity,
                height: MediaQuery.of(context).size.height,
                color: NColors.white,
                child: SingleChildScrollView(
                  physics: ClampingScrollPhysics(),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.fromLTRB(0, 0, 0, 30),
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height * 0.3,
                        decoration: BoxDecoration(
                          color: NColors.grey,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(25),
                            bottomRight: Radius.circular(25),
                          ),
                        ),
                        child: Center(
                          child: Image.asset(widget.prod.img, scale: 0.5),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Padding(
                        padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: widget.prod.title,
                                      fWeight: FontWeight.w600,
                                      fSize: 24.sp,
                                      fFam: 'Gilroy-Bold',
                                    ),
                                    CustomText(
                                      text: widget.prod.qty,
                                      fWeight: FontWeight.w600,
                                      fSize: 16.sp,
                                      txtColor: NColors.darkGrey,
                                    ),
                                  ],
                                ),
                                IconButton(
                                  onPressed: () => service.favourite(ref),
                                  icon:
                                      ref.watch(favouriteProvider)
                                          ? Icon(
                                            Icons.favorite_rounded,
                                            color: NColors.favourite,
                                            size: 22.8.sp,
                                          )
                                          : Icon(
                                            Icons.favorite_border_rounded,
                                            color: NColors.darkGrey,
                                            size: 22.8.sp,
                                          ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    IconButton(
                                      onPressed: () => service.dec(ref),
                                      icon: Icon(Icons.remove),
                                    ),
                                    SizedBox(
                                      width: 45.67.w,
                                      height: 45.67.h,
                                      child: TextField(
                                        enabled: false,
                                        controller: prodUnit,
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                        textDirection: TextDirection.ltr,
                                        showCursor: false,
                                        style: TextStyle(fontSize: 15.sp),
                                        decoration: InputDecoration(
                                          isDense: true,
                                          contentPadding: EdgeInsets.all(10),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(17),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      onPressed:
                                          () => {
                                            service.inc(ref),
                                            newProd.units = int.parse(
                                              prodUnit.text,
                                            ),
                                          },
                                      icon: Icon(Icons.add),
                                    ),
                                  ],
                                ),
                                CustomText(
                                  text: widget.prod.price,
                                  fWeight: FontWeight.w600,
                                  fSize: 24.sp,
                                  fFam: 'Gilroy-Bold',
                                ),
                              ],
                            ),
                            SizedBox(height: 20.h),
                            Divider(thickness: 0.4),
                            CustomExpandable(
                              desc: widget.prod.desc,
                              hText: 'Product Detail',
                            ),
                            Divider(thickness: 0.4),
                            CustomExpandable(
                              desc: widget.prod.desc,
                              hText: 'Nutritions',
                              icn: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: 'Nutritions',
                                    fWeight: FontWeight.w900,
                                    fFam: 'Gilroy',

                                    fSize: 16.sp,
                                  ),
                                  Chip(
                                    padding: EdgeInsets.fromLTRB(0, -0, 0, 0),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                      side: BorderSide.none,
                                    ),
                                    color: WidgetStatePropertyAll(NColors.grey),
                                    visualDensity: VisualDensity(
                                      horizontal: -4,
                                      vertical: -4,
                                    ),
                                    label: CustomText(
                                      text: widget.prod.nutrients,
                                      fWeight: FontWeight.w900,
                                      fSize: 9,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(thickness: 0.4),
                            CustomExpandable(
                              desc: widget.prod.desc,
                              hText: 'Review',
                              icn: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: 'Review',
                                    fWeight: FontWeight.w900,
                                    fFam: 'Gilroy',
                                    fSize: 16.sp,
                                  ),
                                  Row(
                                    children: ProductDetails().starRating(
                                      widget.prod.review,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20.h),
                            CustomButton(
                              action:
                                  () => {
                                    ScaffoldMessenger.of(
                                      context,
                                    ).hideCurrentSnackBar(),
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: CustomText(
                                          text:
                                              '${widget.prod.title} added to cart',
                                          fWeight: FontWeight.w700,
                                          fFam: 'Gilroy-Medium',
                                        ),

                                        // Text(
                                        //   '${widget.prod.title} added to cart',
                                        // ),
                                        duration: Duration(seconds: 5),
                                        backgroundColor: Color(0xFF53B175),
                                      ),
                                    ),
                                    ProductDetails().addToCart(ref, newProd),
                                  },
                              title: 'Add to Basket',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
