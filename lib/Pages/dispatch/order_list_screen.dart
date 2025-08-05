import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:gou/Widgets/custom_search_bar.dart';
import 'package:gou/Widgets/order_widget.dart';
import 'package:gou/Widgets/simple_toggle_buttons.dart';
import 'package:gou/constants/color.dart';
// import 'package:gou/Pages/dispatch/package_screen.dart';
import 'package:gou/Pages/dispatch/scan_screen.dart';
import 'package:gou/Services/auth_service.dart';
import 'package:gou/Widgets/dispatch_widget.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/constants.dart';
import 'package:gou/models/orders.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:intl/intl.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:sliver_grouped_list/sliver_grouped_list.dart';
import 'package:gou/constants/assets.dart';

class OrderListScreen extends StatefulWidget {
  final int plantId;

  const OrderListScreen({super.key, required this.plantId});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    bool showResults = false;
    final currentEmail = authService.getCurrentUser();

    List<String> _catTr = ['Todos', 'Hoy', 'Transportando', 'Completado'];
    //Plants category
    List<String> _plantTypes = ['Todos', 'Hoy', 'Ayer', 'Fecha'];
    int selectedIndex = 0;
    Size size = MediaQuery.of(context).size;
    List<Order> _orderList = Order.orderList;

    final List<String> categories = [
      'All categories',
      'Top categories',
      'Popular now',
    ];

    final groupedData = {
      'A': ['My best friend', 'Good friend of mine', 'Guy I do not know'],
      'B': ['My cat', 'My dog', 'My fish', 'My bird'],
      'C': ['My mom', 'My dad', 'My sis'],
    };

    const double _kHeight = 150.0;

    int _selectedIndex = 0;

    return Scaffold(
      backgroundColor: kSeoulColor3,
      body: ScrollConfiguration(
        behavior: ScrollBehavior(),
        child: GlowingOverscrollIndicator(
          axisDirection: AxisDirection.down,
          color: kSeoulColor3.withValues(alpha: 0.05),
          child: CustomScrollView(
            physics: ClampingScrollPhysics(),
            slivers: [
              SliverAppBar(
                toolbarHeight: 70,
                elevation: 3,
                forceElevated: true,
                backgroundColor: kSeoulColor3,
                pinned: true,
                expandedHeight: 130,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back, color: kBlackColor2),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                titleSpacing: 20.0,
                title: Text(
                  'Ordenes',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: kBlackColor2,
                    letterSpacing: 0.4,
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Buscar',
                                  hintStyle: TextStyle(color: Colors.grey[600]),
                                  prefixIcon: Icon(
                                    Icons.search,
                                    color: Colors.grey[600],
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SliverPadding(
                padding: EdgeInsets.only(top: 26),
                sliver: SliverToBoxAdapter(
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                    itemCount: _orderList.length,
                    itemBuilder: (context, index) {
                      final element = _orderList[index];
                      return OrderWidget(order: element);
                    },
                  ),
                ),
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
          onDestinationSelected: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          backgroundColor: kPrimaryColor,
          surfaceTintColor: kPrimaryColor,
          elevation: 0, // Importante: que no compita con el BoxShadow
          indicatorColor: Colors.transparent,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, size: 30.0, color: kBlackColor2),
              selectedIcon: Icon(Icons.home, size: 30.0, color: kBlackColor2),
              label: '',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.search_outlined,
                size: 30.0,
                color: kBlackColor2,
              ),
              selectedIcon: Icon(Icons.search, size: 30.0, color: kBlackColor2),
              label: '',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.qr_code_scanner_outlined,
                size: 30.0,
                color: kBlackColor2,
              ),
              selectedIcon: Icon(
                Icons.qr_code_scanner,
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
