import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test/utils/app_brand.dart';
import 'package:test/utils/custom.widgets.dart';
import 'package:test/utils/constants.dart';
import 'package:test/utils/variables.dart';
import 'package:test/views/shop.view.dart';
import 'package:test/viewsmodel/main.viewmodel.dart';
import 'package:test/viewsmodel/product_details.viewmodel.dart';
import 'package:test/viewsmodel/shop.viewmodel.dart';
// import 'package:mxe_mobile/base.ui.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: goRouter,

      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        appBarTheme: AppBarTheme(backgroundColor: NColors.white),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: NColors.white,
        ),
        scaffoldBackgroundColor: NColors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: NColors.primary),
      ),
    );
  }
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // ref.watch(mainServiceProvider);

    return Consumer(
      builder: (context, ref, child) {
        // ref.listen(productProvider);
        return ScreenUtilInit(
          builder: (context, child) {
            return Scaffold(
              resizeToAvoidBottomInset: false,
              appBar:
                  MainViewModel.showAppBar(menuIndex)
                      ? AppBar(
                        centerTitle: true,
                        forceMaterialTransparency: true,
                        // leading: Text('${ref.watch(cartProductProvider)}'),
                        title: Image.asset('lib/asset/images/log.png'),
                      )
                      : PreferredSize(
                        preferredSize: Size(0, 20.h),
                        child: AppBar(),
                      ),
              body: MainViewModel.screen(menuIndex),
              bottomNavigationBar: BottomNavigationBar(
                elevation: 1, 
                type: BottomNavigationBarType.fixed,
                currentIndex: menuIndex,
                onTap: (value) {
                  setState(() {
                    menuIndex = value;
                  });
                },
                selectedItemColor: NColors.primary,
                unselectedItemColor: NColors.black,
                items: [
                  BottomNavigationBarItem(
                    icon: Image.asset(
                      'lib/asset/images/store.png',
                      color: MainViewModel.menuSelected(0),
                    ),
                    label: 'Shop',
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset(
                      'lib/asset/images/search.png',
                      color: MainViewModel.menuSelected(1),
                    ),
                    label: 'Explore',
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset(
                      'lib/asset/images/Vector.png',
                      color: MainViewModel.menuSelected(2),
                    ),
                    label: 'Cart',
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset(
                      'lib/asset/images/bookmark.png',
                      color: MainViewModel.menuSelected(3),
                    ),
                    label: 'Favourite',
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset(
                      'lib/asset/images/user.png',
                      color: MainViewModel.menuSelected(4),
                    ),
                    label: 'Account',
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
