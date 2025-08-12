import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:test/utils/app_brand.dart';
import 'package:test/utils/custom.widgets.dart';
import 'package:test/utils/db.dart';
import 'package:test/models/product.model.dart';
import 'package:test/utils/variables.dart';
import 'package:test/viewsmodel/cart.viewmodel.dart';
import 'package:test/viewsmodel/main.viewmodel.dart';
import 'package:test/viewsmodel/product_details.viewmodel.dart';
import 'package:test/viewsmodel/shop.viewmodel.dart';
import 'package:visibility_detector/visibility_detector.dart';

class Shop extends ConsumerStatefulWidget {
  const Shop({super.key});

  @override
  ConsumerState<Shop> createState() => _ShopState();
}

class _ShopState extends ConsumerState<Shop>
    with SingleTickerProviderStateMixin {
  double opacity = 0.0;
  late final AnimationController _controller = AnimationController(
    duration: const Duration(milliseconds: 1500),
    vsync: this,
  );

  late final Animation<Offset> _offsetAnimation = Tween<Offset>(
    begin: const Offset(0.1, 0),
    end: const Offset(0, 0),
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 0), () {
      _controller.forward();
      setState(() {
        opacity = (opacity == 0.0) ? opacity = 1.0 : opacity = 0.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(shopServiceProvider);
    ref.watch(productServiceProvider);
    ref.watch(cartServiceProvider);
    ref.watch(mainServiceProvider);
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: Size(390, 844),
      splitScreenMode: true,
      builder: (context, child) {
        return Consumer(
          builder: (context, ref, child) {
            // ref.watch(productProvider);
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24.71, 0, 24.71, 0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('lib/asset/images/location.png'),
                        SizedBox(width: 5),
                        Text('Dhaka, Banassre'),
                      ],
                    ),
                    SizedBox(height: 20),
                    TextField(
                      cursorHeight: 15.h,
                      controller: searchController,
                      onChanged: (value) {
                        // MainViewModel.menuSelected(5);
                        context.push('/search_result');
                      },
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          onPressed: () {
                            searchController.clear();
                          },
                          icon: Icon(Icons.cancel, color: NColors.darkGrey),
                        ),
                        prefixIcon: Image(
                          image: AssetImage('lib/asset/images/searchbar.png'),
                        ),
                        isDense: true,
                        hintText: 'Search Store',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          fontFamily: 'Gilroy',
                        ),
                        // label: CustomText(
                        //   text: 'Search Store',
                        //   fWeight: FontWeight.w700,
                        // ),
                        labelStyle: TextStyle(fontSize: 14),
                        filled: true,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        fillColor: NColors.grey,
                      ),
                    ),
                    SizedBox(height: 10.h),

                    SizedBox(
                      width: double.infinity,
                      height: 140.h,
                      child: CarouselSlider(
                        items: [
                          Image.asset('lib/asset/images/banner.png'),
                          Image.asset('lib/asset/images/banner.png'),
                        ],
                        options: CarouselOptions(
                          aspectRatio: 16 / 6,
                          viewportFraction: 1,
                          autoPlay: true,
                          autoPlayCurve: Curves.easeInOutCubic,
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    ...productDB.map(
                      (e) => Column(
                        children: [
                          Column(
                            children: [
                              SizedBox(height: 10.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: e['title'],
                                    fWeight: FontWeight.w600,
                                    fSize: 24.sp,
                                  ),
                                  TextButton(
                                    onPressed: () {},
                                    child: CustomText(
                                      text: 'See all',
                                      fWeight: FontWeight.w600,
                                      fSize: 16.sp,
                                      txtColor: NColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              e['categories'] != null
                                  ? SizedBox(
                                    width: double.infinity,
                                    height: 155.51.h,
                                    child: ListView(
                                      scrollDirection: Axis.horizontal,
                                      children: [
                                        ...e['categories'].map(
                                          (el) => Container(
                                            decoration: BoxDecoration(
                                              color: Color(el['color']),

                                              borderRadius:
                                                  BorderRadius.circular(18),
                                            ),
                                            margin: EdgeInsets.fromLTRB(
                                              0,
                                              0,
                                              10.h,
                                              0,
                                            ),
                                            width: 248.w,
                                            height: 105.h,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                    15,
                                                    0,
                                                    15,
                                                    0,
                                                  ),
                                              child: Center(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                      el['image'],
                                                      width: 71.w,
                                                    ),
                                                    SizedBox(width: 15),
                                                    CustomText(
                                                      text: el['name'],
                                                      fWeight: FontWeight.w800,
                                                      fSize: 20.sp,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                  : SizedBox.shrink(),
                              SizedBox(
                                width: double.infinity,
                                height: 265.51.h,
                                child: ListView(
                                  scrollDirection: Axis.horizontal,
                                  children: [
                                    ...e['products'].map(
                                      (element) => SlideTransition(
                                        position: _offsetAnimation,

                                        child: AnimatedOpacity(
                                          opacity: opacity,
                                          onEnd: () {
                                            setState(() {
                                              opacity = 1.0;
                                            });
                                          },
                                          curve: Curves.easeInOut,
                                          duration: Duration(
                                            milliseconds: 2000,
                                          ),
                                          child: ProductsWidget(
                                            prod: Product.fromMap(element),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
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
    );
  }
}
