import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:test/utils/app_brand.dart';
import 'package:test/utils/custom.widgets.dart';
import 'package:test/viewsmodel/filter.viewmodel.dart';
import 'package:test/viewsmodel/product_details.viewmodel.dart';

class FilterScreen extends ConsumerStatefulWidget {
  final List<Map<String, dynamic>> rawData;
  final List initFilters;
  const FilterScreen({
    super.key,
    required this.rawData,
    required this.initFilters,
  });

  @override
  ConsumerState<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends ConsumerState<FilterScreen> {
  List filterResult = [];
  List filteredBrands = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      filterResult = [];
      filterResult = Filter.fetchCat(ref);
      filteredBrands = Filter.fetchBrand(ref);
      Filter.filteredList = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.close),
        ),
        title: CustomText(
          text: 'Filters',
          fWeight: FontWeight.w600,
          fSize: 20.sp,
          fFam: 'Gilroy-Bold',
        ),
        backgroundColor: NColors.white,
      ),
      body: SafeArea(
        bottom: false,
        child: Consumer(
          builder: (context, ref, child) {
            return ScreenUtilInit(
              designSize: Size(390, 844),
              splitScreenMode: true,
              builder: (context, child) {
                return Container(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height,
                  decoration: BoxDecoration(
                    color: NColors.grey,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(24.71, 30, 24.71, 10.h),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height - 220.h,
                          width: double.infinity,
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: 'Categories',
                                  fWeight: FontWeight.w600,
                                  fFam: 'Gilroy-Bold',
                                  fSize: 24.sp,
                                ),
                                SizedBox(height: 20.h),
                                ...filterResult.map(
                                  (e) => CustomCheckListTile(
                                    title: e,
                                    checked:
                                        widget.initFilters.contains(e)
                                            ? true
                                            : false,
                                  ),
                                ),

                                // CheckboxListTile(
                                //   activeColor: NColors.primary,
                                //   controlAffinity:
                                //       ListTileControlAffinity.leading,
                                //   shape: RoundedRectangleBorder(
                                //     borderRadius: BorderRadius.all(
                                //       Radius.circular(10),
                                //     ),
                                //   ),
                                //   contentPadding: EdgeInsets.symmetric(
                                //     horizontal: 0.0,
                                //   ),
                                //   visualDensity: VisualDensity(horizontal: -4),
                                //   value: true,
                                //   onChanged: (val) {},
                                //   dense: true,
                                //   title: CustomText(
                                //     text: 'Noodles and Pasta',
                                //     fFam: 'Gilroy-Medium',
                                //     fSize: 16.sp,
                                //     fWeight: FontWeight.w400,
                                //   ),
                                // ),
                                SizedBox(height: 20.h),
                                CustomText(
                                  text: 'Brand',
                                  fWeight: FontWeight.w600,
                                  fFam: 'Gilroy-Bold',
                                  fSize: 24.sp,
                                ),
                                SizedBox(height: 20.h),
                                ...filteredBrands.map(
                                  (el) => CustomCheckListTile(
                                    title: el,
                                    checked:
                                        widget.initFilters.contains(el)
                                            ? true
                                            : false,
                                  ),
                                ),
                                SizedBox(height: 20.h),
                              ],
                            ),
                          ),
                        ),
                        CustomButton(
                          action:
                              () => {
                                // setState(() {
                                //   widget.initFilters=Filter.filteredList ;
                                // }),
                                context.pop(
                                  Filter.applyFilter(
                                    ref,
                                    widget.rawData,
                                    Filter.filteredList,
                                  ),
                                ),
                              },
                          title: 'Apply Filter',
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
