import 'package:gou/Widgets/common_image_view.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:gou/constants/color.dart';

final List<String> bannerImages = [
  'assets/images/varadero.png',
  'assets/images/varadero.png',
  'assets/images/varadero.png',
];

Widget OfferCarouselWidget() {
  return CarouselSlider(
    options: CarouselOptions(
      height: 250,
      autoPlay: true,
      autoPlayInterval: const Duration(seconds: 3),
      enlargeCenterPage: false, // No agrandar el slide central
      viewportFraction: 0.9, // Muestra un poco del siguiente/previo
      aspectRatio: 16 / 9,
      enableInfiniteScroll: true,
    ),
    items:
        bannerImages.map((imagePath) {
          return Builder(
            builder: (BuildContext context) {
              return Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 6,
                ), // Espacio entre slides
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: kPrimaryColor.withValues(alpha: 0.02),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: Offset(7, 7),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        // horizontal: 0,
                        vertical: 13,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CommonImageView(
                            height: 160,
                            // width: Get.width,
                            radius: 11.0,
                            imagePath: imagePath,
                          ),
                          SizedBox(height: 13),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MyText(
                                text: 'Name',
                                size: 13,
                                color: kDarkGreyColor,
                                weight: FontWeight.w600,
                              ),
                              MyText(
                                text: '~30 min',
                                size: 12,
                                color: kBlackColor,
                                weight: FontWeight.w500,
                              ),
                            ],
                          ),
                          SizedBox(height: 13),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 5.0,
                                children: [
                                  Image.asset(
                                    'assets/images/star_fill.png',
                                    height: 13,
                                  ),
                                  MyText(
                                    text: '12',
                                    size: 12,
                                    color: kRatingColor,
                                    weight: FontWeight.w500,
                                  ),
                                  MyText(
                                    text: '(234 reviews)',
                                    size: 12,
                                    color: kBlackColor.withValues(alpha: .4),
                                  ),
                                ],
                              ),
                              MyText(
                                text: '~2500 CUP',
                                size: 12,
                                color: kBlackColor.withValues(alpha: .4),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 30,
                      left: 25,
                      right: 25,
                      child: Container(
                        width: 265,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: Image.asset(
                                'assets/images/heart_empty.png',
                                height: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }).toList(),
  );
}
