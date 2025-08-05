import 'package:gou/Pages/dispatch/qr_scanner_screen.dart';
import 'package:gou/Pages/map/offline_map_screen.dart';
import 'package:gou/Pages/trip/plan_your_trip_screen.dart';
import 'package:gou/Widgets/offer_carousel_widget.dart';
import 'package:gou/Widgets/simple_toggle_buttons.dart';
import 'package:gou/Widgets/suggetion_card_widget.dart';
import 'package:gou/constants/color.dart';
import 'package:gou/Services/auth_service.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScrenState();
}

class _HomeScrenState extends State<HomeScreen> {
  AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    int _selectedIndex = 0;
    final List<Map<String, dynamic>> suggestions = [
      {'image': 'assets/images/sharing.png', 'label': 'Compartir'},
      {'image': 'assets/images/package.png', 'label': 'Paquetes'},
      {'image': 'assets/images/calendar.png', 'label': 'Reserva'},
      {'image': 'assets/images/truck.png', 'label': 'Carga'},
    ];

    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: ScrollConfiguration(
        behavior: ScrollBehavior(),
        child: GlowingOverscrollIndicator(
          axisDirection: AxisDirection.down,
          color: kPrimaryColor,
          child: CustomScrollView(
            physics: ClampingScrollPhysics(),
            slivers: [
              SliverAppBar(
                toolbarHeight: 70,
                elevation: 4,
                forceElevated: true,
                backgroundColor: kPrimaryColor,
                titleSpacing: 12,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    MyText(
                      size: 22,
                      text: 'gou',
                      letterSpacing: 0.4,
                      weight: FontWeight.w800,
                      color: kBlackColor2,
                    ),
                  ],
                ),
                pinned: true,
                expandedHeight: 130,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    color: kPrimaryColor,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => Get.to(() => PlanYourTripScreen()),
                              splashColor: Colors.black.withOpacity(
                                0.1,
                              ), // Personaliza el efecto
                              child: Ink(
                                decoration: BoxDecoration(
                                  color: kSecondaryColor2,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: kSecondaryColor2),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 14,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.search,
                                      size: 20,
                                      color: kBlackColor2,
                                    ),
                                    SizedBox(width: 10),
                                    MyText(
                                      size: 16,
                                      text: '¿A donde vamos?',
                                      letterSpacing: 0.4,
                                      weight: FontWeight.w600,
                                      color: kBlackColor2,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: EdgeInsets.only(right: 20, top: 0, left: 20),
                    child: GestureDetector(
                      onTap: () {},
                      child: Icon(
                        Icons.account_circle_outlined,
                        size: 30.0,
                        color: kBlackColor2,
                      ),
                    ),
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Container(
                  height: 10,
                  color: kGreyColor.withValues(alpha: 0.05),
                ), // Separación vertical
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: MyText(
                    size: 16,
                    text: 'Opciones populares',
                    letterSpacing: 0.4,
                    weight: FontWeight.w600,
                    color: kBlackColor2,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                        suggestions.length,
                        (i) => SuggestionCardWidget(
                          imageAsset: suggestions[i]['image'],
                          label: suggestions[i]['label'],
                          onTap: () => setState(() => _selectedIndex = i),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  height: 10,
                  color: kGreyColor.withValues(alpha: 0.05),
                ), // Separación vertical
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: MyText(
                    size: 16,
                    text: 'Promociones',
                    letterSpacing: 0.4,
                    weight: FontWeight.w600,
                    color: kBlackColor2,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: OfferCarouselWidget(),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  height: 10,
                  color: kGreyColor.withValues(alpha: 0.05),
                ), // Separación vertical
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: kBlackColor2.withValues(alpha: .1),
              spreadRadius: 0,
              blurRadius: 3,
              offset: Offset(0, -1),
            ),
          ],
        ),
        child: NavigationBar(
          height: 50,
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) async {
            setState(() {
              _selectedIndex = index;
            });

            Widget screen;
            switch (index) {
              case 0:
                screen = const HomeScreen();
                break;
              // case 1:
              //   screen = const QrScannerScreen();
              //   break;
              // case 2:
              //   // screen = const MapScreen();
              //   screen = OfflineMapExample();
              //   break;
              // case 3:
              //   screen = const QrScannerScreen();
              //   break;
              default:
                return;
            }

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => screen),
            );
          },
          backgroundColor: kPrimaryColor,
          surfaceTintColor: kPrimaryColor,
          elevation: 0,
          indicatorColor: Colors.transparent,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
          destinations: const [
            NavigationDestination(
              icon: Icon(
                Icons.home_outlined,
                size: 30.0,
                color: kBlackColor2,
              ),
              selectedIcon: Icon(
                Icons.home,
                size: 30.0,
                color: kBlackColor2,
              ),
              label: '',
            ),
             NavigationDestination(
              icon: Icon(
                Icons.directions_car_outlined,
                size: 30.0,
                color: kBlackColor2,
              ),
              selectedIcon: Icon(
                Icons.directions_car_filled,
                size: 30.0,
                color: kBlackColor2,
              ),
              label: '',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.hotel_outlined,
                size: 30.0,
                color: kBlackColor2,
              ),
              selectedIcon: Icon(
                Icons.car_crash,
                size: 30.0,
                color: kBlackColor2,
              ),
              label: '',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.room_service_outlined,
                size: 30.0,
                color: kBlackColor2,
              ),
              selectedIcon: Icon(
                Icons.room_service,
                size: 30.0,
                color: kBlackColor2,
              ),
              label: '',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.grid_view_outlined,
                size: 30.0,
                color: kBlackColor2,
              ),
              selectedIcon: Icon(
                Icons.grid_view_sharp,
                size: 30.0,
                color: kBlackColor2,
              ),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}
