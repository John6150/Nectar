import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:test/models/product.model.dart' as ProdModel;
import 'package:test/utils/app_brand.dart';
import 'package:test/models/product.model.dart';
import 'package:test/utils/variables.dart';
import 'package:test/viewsmodel/cart.viewmodel.dart';
import 'package:test/viewsmodel/filter.viewmodel.dart';
import 'package:test/viewsmodel/main.viewmodel.dart';
import 'package:test/viewsmodel/product_details.viewmodel.dart';
import 'package:test/viewsmodel/shop.viewmodel.dart';
import 'package:visibility_detector/visibility_detector.dart';

class CustomText extends StatelessWidget {
  final String text;
  final FontWeight fWeight;
  final Color? txtColor;
  final double? fSize;
  final String? fFam;
  const CustomText({
    super.key,
    required this.text,
    required this.fWeight,
    this.txtColor,
    this.fSize,
    this.fFam,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: fFam ?? 'Gilroy',
        fontStyle: FontStyle.normal,
        fontWeight: fWeight,
        fontSize: fSize,
        color: txtColor,
      ),
    );
  }
}

class ProductsWidget extends ConsumerStatefulWidget {
  final Product prod;
  const ProductsWidget({super.key, required this.prod});

  @override
  ConsumerState<ProductsWidget> createState() => _ProductsWidgetState();
}

class _ProductsWidgetState extends ConsumerState<ProductsWidget> {
  final Shop service = Shop();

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

    return Consumer(
      builder: (context, ref, child) {
        ref.watch(cartServiceProvider);
        ref.watch(mainServiceProvider);
        ref.watch(shopServiceProvider);
        ref.watch(productServiceProvider);
        return GestureDetector(
          onTap: () => context.go('/product_details', extra: widget.prod),
          child: Container(
            margin: EdgeInsets.fromLTRB(0.w, 10.h, 15.w, 10.h),
            width: 173.w,
            height: 185.51.h,
            decoration: BoxDecoration(
              border: Border.all(width: 0.1.sp, color: NColors.black),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: EdgeInsets.fromLTRB(10, 20, 10, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Image.asset(
                        widget.prod.img,
                        width: 110.w,
                        height: 100.h,
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomText(
                      text: widget.prod.title,
                      fWeight: FontWeight.w900,
                      fSize: 16.sp,
                    ),
                    CustomText(
                      text: widget.prod.qty,
                      fWeight: FontWeight.w400,
                      fSize: 14.sp,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      text: widget.prod.price,
                      fWeight: FontWeight.w900,
                      fSize: 18.sp,
                    ),
                    IconButton(
                      style: ButtonStyle(
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        backgroundColor: WidgetStatePropertyAll(
                          NColors.primary,
                        ),
                      ),

                      // onPressed:
                      //     () => ref.read(cartProductProvider).add(widget.prod),
                      onPressed:
                          () => {
                            ScaffoldMessenger.of(context).hideCurrentSnackBar(),
                            customSnackBar(
                              context,
                              '${widget.prod.title} added to cart',
                              NColors.primary,
                            ),
                            service.addToCart(ref, newProd),
                          },
                      icon: Icon(Icons.add, color: NColors.white, weight: 900),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ProductsWidgetTwo extends ConsumerStatefulWidget {
  final Product prod;
  final bool isPrimary;
  const ProductsWidgetTwo({
    super.key,
    required this.prod,
    required this.isPrimary,
  });

  @override
  ConsumerState<ProductsWidgetTwo> createState() => _ProductsWidgetTwoState();
}

class _ProductsWidgetTwoState extends ConsumerState<ProductsWidgetTwo>
    with SingleTickerProviderStateMixin {
  final Shop service = Shop();
  double opacity = 0.0;
  late final AnimationController _controller = AnimationController(
    duration: const Duration(milliseconds: 1500),
    vsync: this,
  );

  late final Animation<Offset> _offsetAnimation = Tween<Offset>(
    begin: const Offset(0, -0.1),
    end: const Offset(0, 0),
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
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
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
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

    return SlideTransition(
      position: _offsetAnimation,
      child: AnimatedOpacity(
        opacity: opacity,
        onEnd: () {
          setState(() {
            opacity = 1.0;
          });
        },
        curve: Curves.easeInOut,
        duration: Duration(milliseconds: 2000),
        child: Consumer(
          builder: (context, ref, child) {
            ref.watch(productServiceProvider);
            ref.watch(mainServiceProvider);
            ref.watch(shopServiceProvider);
            ref.watch(cartServiceProvider);
            return GestureDetector(
              onTap: () => context.go('/product_details', extra: widget.prod),
              child: Container(
                margin: EdgeInsets.fromLTRB(0.w, 10.h, 15.w, 10.h),
                width: 173.w,
                height: 185.51.h,
                decoration: BoxDecoration(
                  border: Border.all(width: 0.1.sp, color: NColors.black),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.fromLTRB(10, 20, 10, 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Image.asset(
                            widget.prod.img,
                            width: 110.w,
                            height: 100.h,
                          ),
                        ),
                        SizedBox(height: 20),
                        CustomText(
                          text: widget.prod.title,
                          fWeight: FontWeight.w900,
                          fSize: 16.sp,
                        ),
                        CustomText(
                          text: widget.prod.qty,
                          fWeight: FontWeight.w400,
                          fSize: 14.sp,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: widget.prod.price,
                          fWeight: FontWeight.w900,
                          fSize: 18.sp,
                        ),
                        IconButton(
                          style: ButtonStyle(
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            backgroundColor: WidgetStatePropertyAll(
                              NColors.primary,
                            ),
                          ),

                          // onPressed:
                          //     () => ref.read(cartProductProvider).add(widget.prod),
                          onPressed:
                              () => {
                                ScaffoldMessenger.of(
                                  context,
                                ).hideCurrentSnackBar(),
                                customSnackBar(
                                  context,
                                  '${widget.prod.title} added to cart',
                                  NColors.primary,
                                ),
                                service.addToCart(ref, newProd),
                              },
                          icon: Icon(
                            Icons.add,
                            color: NColors.white,
                            weight: 900,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class CustomExpandable extends StatefulWidget {
  final String desc;
  final String hText;
  final Widget? icn;
  const CustomExpandable({
    super.key,
    required this.desc,
    required this.hText,
    this.icn,
  });

  @override
  State<CustomExpandable> createState() => _CustomExpandableState();
}

class _CustomExpandableState extends State<CustomExpandable> {
  @override
  Widget build(BuildContext context) {
    return ExpandablePanel(
      theme: ExpandableThemeData(
        bodyAlignment: ExpandablePanelBodyAlignment.center,
        alignment: Alignment.topCenter,
        collapseIcon: Icons.keyboard_arrow_down_sharp,
        expandIcon: Icons.keyboard_arrow_right_sharp,
        iconRotationAngle: 2,
        headerAlignment: ExpandablePanelHeaderAlignment.center,
        iconPlacement: ExpandablePanelIconPlacement.right,
      ),
      controller: ExpandableController(),
      collapsed: Text(''),
      header:
          widget.icn ??
          CustomText(
            text: widget.hText,
            fWeight: FontWeight.w900,
            fFam: 'Gilroy',

            fSize: 16.sp,
          ),
      expanded: CustomText(
        text: widget.desc,
        fWeight: FontWeight.w400,
        fSize: 14.sp,
      ),
    );
  }
}

class CustomButton extends ConsumerStatefulWidget {
  final String title;
  final void Function() action;
  const CustomButton({super.key, required this.title, required this.action});

  @override
  ConsumerState<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends ConsumerState<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 67.h,
      child: TextButton(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
          ),
          backgroundColor: WidgetStatePropertyAll(NColors.primary),
        ),
        onPressed: widget.action,
        child: CustomText(
          text: widget.title,
          fWeight: FontWeight.w600,
          fSize: 18.sp,
          fFam: 'Gilroy-Bold',
          txtColor: NColors.white,
        ),
      ),
    );
  }
}

class CustomButtonTwo extends CustomButton {
  final String price;
  const CustomButtonTwo({
    super.key,
    required super.title,
    required super.action,
    required this.price,
  }) : super();

  @override
  ConsumerState<CustomButtonTwo> createState() => _CustomButtonTwoState();
}

class _CustomButtonTwoState extends ConsumerState<CustomButtonTwo> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 67.h,
      child: TextButton(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
          ),
          backgroundColor: WidgetStatePropertyAll(NColors.primary),
        ),
        onPressed: widget.action,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              text: widget.title,
              fWeight: FontWeight.w600,
              fSize: 18.sp,
              fFam: 'Gilroy-Bold',
              txtColor: NColors.white,
            ),
            SizedBox(width: 20.w),
            Container(
              width: 100.w,
              height: 40.h,
              padding: EdgeInsets.only(left: 10, right: 10),
              decoration: BoxDecoration(
                color: const Color.fromARGB(88, 124, 124, 124),
                borderRadius: BorderRadius.circular(10),
              ),

              child: Center(
                child: Text(
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  maxLines: 1,
                  widget.price,

                  style: TextStyle(
                    color: NColors.white,
                    fontFamily: 'Gilroy-Medium',
                    fontWeight: FontWeight.w600,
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

class CustomCheckListTile extends ConsumerStatefulWidget {
  final String title;
  final bool checked;
  const CustomCheckListTile({
    super.key,
    required this.title,
    required this.checked,
  });

  @override
  ConsumerState<CustomCheckListTile> createState() =>
      _CustomCheckListTileState();
}

class _CustomCheckListTileState extends ConsumerState<CustomCheckListTile> {
  bool isChecked = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      isChecked = widget.checked ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      activeColor: NColors.primary,
      controlAffinity: ListTileControlAffinity.leading,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 0.0),
      visualDensity: VisualDensity(horizontal: -4),
      value: isChecked,
      onChanged: (val) {
        setState(() {
          isChecked = val!;
          val
              ? setState(() {
                Filter.filteredList.add(widget.title);
              })
              : setState(() {
                Filter.filteredList.remove(widget.title);
              });
        });
      },
      dense: true,
      title: CustomText(
        text: widget.title,
        fFam: 'Gilroy-Medium',
        fSize: 16.sp,
        fWeight: FontWeight.w400,
      ),
    );
  }
}

class CartItem extends StatefulWidget {
  final CartProd prod;

  const CartItem({super.key, required this.prod});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem>
    with SingleTickerProviderStateMixin {
  final ProductDetails service = ProductDetails();

  double opacity = 0.0;
  late final AnimationController _controller = AnimationController(
    duration: const Duration(milliseconds: 1000),
    vsync: this,
  );

  late final Animation<Offset> _offsetAnimation = Tween<Offset>(
    begin: const Offset(0.1, 0),
    end: const Offset(0, 0),
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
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
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offsetAnimation,
      child: AnimatedOpacity(
        opacity: opacity,
        onEnd: () {
          setState(() {
            opacity = opacity == 0 ? 1.0 : opacity;
          });
        },
        curve: Curves.easeInOut,
        duration: Duration(milliseconds: 2000),
        child: Consumer(
          builder: (context, ref, child) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 90.w,
                          height: 90.h,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              fit: BoxFit.contain,
                              image: AssetImage(widget.prod.img),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: widget.prod.title,
                                  fWeight: FontWeight.w400,
                                  fFam: 'Golroy-Bold',
                                  fSize: 16.sp,
                                ),
                                CustomText(
                                  text: widget.prod.qty,
                                  fWeight: FontWeight.w400,
                                  fSize: 14.sp,
                                ),
                              ],
                            ),
                            SizedBox(height: 20.h),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                IconButton(
                                  onPressed:
                                      () => {
                                        setState(() {
                                          widget.prod.units =
                                              (widget.prod.units ?? 0) >= 2
                                                  ? (widget.prod.units ?? 0) - 1
                                                  : 1;
                                          Cart.calcPrice(
                                            ref.watch(cartProductProvider),
                                            ref,
                                          );
                                        }),
                                      },
                                  icon: Icon(Icons.remove),
                                ),
                                SizedBox(
                                  width: 45.67.w,
                                  height: 45.67.h,
                                  child: TextFormField(
                                    enabled: false,
                                    controller: TextEditingController(
                                      text: widget.prod.units.toString(),
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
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
                                        setState(() {
                                          widget.prod.units =
                                              (widget.prod.units ?? 0) + 1;
                                        }),
                                        Cart.calcPrice(
                                          ref.watch(cartProductProvider),
                                          ref,
                                        ),

                                        // newProd.units = int.parse(prodUnit.text),
                                      },
                                  icon: Icon(Icons.add),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            _controller.reset();
                            _controller.reverse();

                            Future.delayed(Durations.medium1, () {
                              Cart.rmvCartItem(ref, widget.prod);
                              _controller.forward();
                            });
                            ScaffoldMessenger.of(context).hideCurrentSnackBar();
                            customSnackBar(
                              context,
                              '${widget.prod.title} removed from cart',
                              NColors.darkGrey,
                            );
                          },
                          icon: Icon(Icons.close),
                        ),
                        // IconButton(onPressed: widget.func, icon: Icon(Icons.close)),
                        SizedBox(height: 30.h),
                        CustomText(
                          text:
                              '＄${((double.parse(widget.prod.price.toString().substring(1)) * widget.prod.units!)).toStringAsFixed(2)}',
                          fWeight: FontWeight.w600,
                          fSize: 18.sp,
                          fFam: 'Gilroy',
                        ),
                      ],
                    ),
                  ],
                ),
                Divider(thickness: 0.5),
              ],
            );
          },
        ),
      ),
    );
  }
}

dynamic customSnackBar(context, String msg, Color color) =>
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: CustomText(
          text: '$msg',
          fWeight: FontWeight.w700,
          fFam: 'Gilroy-Medium',
        ),

        // Text(
        //   '${widget.prod.title} added to cart',
        // ),
        duration: Duration(seconds: 5),
        backgroundColor: color,
      ),
    );
