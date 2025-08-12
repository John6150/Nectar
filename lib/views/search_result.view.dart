import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:test/utils/app_brand.dart';
import 'package:test/utils/custom.widgets.dart';
import 'package:test/models/product.model.dart';
import 'package:test/utils/variables.dart';
import 'package:test/viewsmodel/filter.viewmodel.dart';
import 'package:test/viewsmodel/product_details.viewmodel.dart';
import 'package:test/viewsmodel/search_result.viewmodel.dart';

class SearchResultScreen extends StatefulWidget {
  // final List<Map<String, dynamic>>? refinedData;
  const SearchResultScreen({super.key});

  @override
  State<SearchResultScreen> createState() => _SearchResultScreenState();
}

class _SearchResultScreenState extends State<SearchResultScreen>
    with SingleTickerProviderStateMixin {
  List<Map<String, dynamic>> searchRes = [];
  List<Map<String, dynamic>> refinedData = [];
  double opacity = 0.0;
  late final AnimationController _controller = AnimationController(
    duration: const Duration(milliseconds: 1500),
    vsync: this,
  );

  late final Animation<Offset> _offsetAnimation = Tween<Offset>(
    begin: const Offset(0, 0.3),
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
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(),
      body: ScreenUtilInit(
        minTextAdapt: true,
        designSize: Size(390, 844),
        splitScreenMode: true,
        builder: (context, child) {
          return Consumer(
            builder: (context, ref, child) {
              // ref.watch(productProvider);
              return Padding(
                padding: const EdgeInsets.fromLTRB(24.71, 0, 24.71, 0),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: TextField(
                              autofocus: true,
                              controller: searchController,
                              onChanged: (value) {
                                setState(() {
                                  searchRes.clear();
                                  searchRes = Search.searchResult(value);
                                });
                              },
                              decoration: InputDecoration(
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    searchController.clear();
                                  },
                                  icon: Icon(
                                    Icons.cancel,
                                    color: NColors.darkGrey,
                                  ),
                                ),
                                prefixIcon: Image(
                                  image: AssetImage(
                                    'lib/asset/images/searchbar.png',
                                  ),
                                ),
                                isDense: true,
                                hintText: 'Search Store',
                                hintStyle: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 14,
                                  fontFamily: 'Gilroy',
                                ),
                                labelStyle: TextStyle(fontSize: 14),
                                filled: true,
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                fillColor: NColors.grey,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () async {
                              dynamic res = await context.push(
                                '/filter',
                                extra: {
                                  "rawData": searchRes,
                                  "filter": Filter.filteredList,
                                },
                              );
                              setState(() {
                                refinedData =
                                    (res == null)
                                        ? <Map<String, dynamic>>[]
                                        : res['data'] ??
                                            <Map<String, dynamic>>[];
                                Filter.filteredList =
                                    (res == null)
                                        ? <Map<String, dynamic>>[]
                                        : res['filters'] ??
                                            <Map<String, dynamic>>[];
                              });
                              // print(Filter.filteredList);
                            },
                            icon: Image.asset('lib/asset/images/filter.png'),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      refinedData.isEmpty
                          ? searchRes.isNotEmpty
                              ? SingleChildScrollView(
                                child: SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height - 223,
                                  width: double.infinity,
                                  child: GridView.builder(
                                    itemCount: searchRes.length,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisSpacing: 0.sp,
                                          mainAxisSpacing: 0.sp,
                                          mainAxisExtent: 285.h,
                                          // childAspectRatio: 0.599.sp,
                                          crossAxisCount: 2,
                                        ),
                                    itemBuilder: (context, index) {
                                      return ProductsWidgetTwo(
                                        isPrimary: true,
                                        prod: Product(
                                          title: searchRes[index]['name'],
                                          price: searchRes[index]['price'],
                                          qty: searchRes[index]['quantity'],
                                          img: searchRes[index]['image'],
                                          desc: searchRes[index]['description'],
                                          nutrients:
                                              searchRes[index]['nutrients'],
                                          review: searchRes[index]['review'],
                                          productId:
                                              searchRes[index]['productId'],
                                          category:
                                              searchRes[index]['category'],
                                          brands: searchRes[index]['brands'],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              )
                              : SizedBox(
                                width: double.infinity,
                                height:
                                    MediaQuery.of(context).size.height - 223.h,
                                child: Center(
                                  child: CustomText(
                                    text:
                                        searchController.text == ''
                                            ? 'Enter a keyword to search'
                                            : 'Sorry, not found',
                                    fWeight: FontWeight.normal,
                                  ),
                                ),
                              )
                          : SingleChildScrollView(
                            child: SizedBox(
                              height: MediaQuery.of(context).size.height - 223,
                              width: double.infinity,
                              child: GridView.builder(
                                itemCount: refinedData.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisSpacing: 0.sp,
                                      mainAxisSpacing: 0.sp,
                                      mainAxisExtent: 285.h,
                                      // childAspectRatio: 0.599.sp,
                                      crossAxisCount: 2,
                                    ),
                                itemBuilder: (context, index) {
                                  return ProductsWidgetTwo(
                                    isPrimary: true,
                                    prod: Product(
                                      title: refinedData[index]['name'],
                                      price: refinedData[index]['price'],
                                      qty: refinedData[index]['quantity'],
                                      img: refinedData[index]['image'],
                                      desc: refinedData[index]['description'],
                                      nutrients:
                                          refinedData[index]['nutrients'],
                                      review: refinedData[index]['review'],
                                      productId:
                                          refinedData[index]['productId'],
                                      category: refinedData[index]['category'],
                                      brands: refinedData[index]['brands'],
                                    ),
                                  );
                                },
                              ),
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
