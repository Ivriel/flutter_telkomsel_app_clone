import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:telkomsel_app/screens/home/components/card_info_home_1.dart';
import 'package:telkomsel_app/screens/home/components/card_info_home_2.dart';
import 'package:telkomsel_app/screens/home/components/recommended_card.dart';
import 'package:telkomsel_app/screens/home/components/whats_new_card.dart';
import 'package:telkomsel_app/themes.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List cards = [const CardInfoHome(), const CardInfoHome2()];

  int currentIndex = 0; // buat carousel

  @override
  Widget build(BuildContext context) {
    Widget headerContent(String icon, String text) {
      return Container(
        margin: const EdgeInsets.only(top: 15, right: 10),
        padding: const EdgeInsets.fromLTRB(8, 5, 2, 5),
        decoration: BoxDecoration(
            color: darkRedColor, borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: [
            Image.asset(
              icon,
              width: 10,
            ),
            const SizedBox(width: 10),
            Text(
              text,
              style: boldText13.copyWith(color: whiteColor),
            ),
            const SizedBox(
              width: 10,
            ),
            Icon(Icons.chevron_right_rounded, color: whiteColor)
          ],
        ),
      );
    }

    Widget header() {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Hi James',
                  style: boldText15.copyWith(color: whiteColor),
                ),
                const Spacer(), // dia ini kaya justify between. gausah pake bungkus bungkus widget kebanyakan
                Icon(Icons.qr_code_rounded, color: whiteColor, size: 28),
                const SizedBox(width: 12),
                Image.asset('assets/icons/icon-email.png', width: 32),
                const SizedBox(width: 12),
                Image.asset(
                  'assets/icons/icon-help.png',
                  width: 25,
                )
              ],
            ),
            const SizedBox(height: 3),
            Row(
              children: [
                Text('085157344265',
                    style: boldText15.copyWith(color: whiteColor)),
                const SizedBox(width: 7),
                Image.asset('assets/icons/icon-add.png', width: 14)
              ],
            ),
            Row(
              children: [
                headerContent('assets/icons/icon-love.png', '19 Poin'),
                headerContent('assets/icons/icon-star.png', 'Daily Check In')
              ],
            )
          ],
        ),
      );
    }

    Widget indicator(int index) {
      return Container(
        width: currentIndex == index
            ? 18
            : 5, // decide jadi kaya garis biasa apa titik doang (ketika digeser)
        height: 5,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
            // decide apakh jadi warna putih full apa ada kaya blur dikit
            color: currentIndex == index
                ? whiteColor
                : whiteColor.withOpacity(0.7),
            borderRadius: BorderRadius.circular(4)),
      );
    }

    Widget cardInfo() {
      int index = -1; // buak carousel
      return Column(
        children: [
          CarouselSlider(
            items: cards
                .map<Widget>((card) => Container(
                      child: card,
                    ))
                .toList(),
            options: CarouselOptions(
                // ini udah ngatur tinggi semua container content nya
                height: 333,
                enableInfiniteScroll: false,
                viewportFraction: 1,
                initialPage: 0,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentIndex = index;
                  });
                }),
          ),
          const SizedBox(height: 30),
          Row(
            // ini buat indikator slidernya (carousel)
            mainAxisAlignment: MainAxisAlignment.center,
            children: cards.map((e) {
              // buat carousel
              index += 1;
              return indicator(index);
            }).toList(),
          )
        ],
      );
    }

    Widget recommendedForYou() {
      return Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 16,top: 45,right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recommended for you', style: nunitoExtraBoldText18),
                const Spacer(),
                Text(
                  'See all',
                  style: regularText12.copyWith(color: blueColor),
                )
              ],
            ),
          ),
         const SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                RecommendedCard(title: 'Kuota Ketengan Unli...',time: '29 Jun 2021 13:08:07',price: '4,200'),
                SizedBox(width: 16),
                RecommendedCard(title: 'Ketengan Kuota Bela ...',time: '29 Jun 2021 13:05:07',price: '5,500')
              ],
            ),
          )
        ],
      );
    }

    Widget whatsNew(){
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16,bottom: 14),
            child: Text('What`s new? ',style: nunitoExtraBoldText18),
          ),
          const SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                WhatsNewCard(image: 'assets/images/video-subscription.png',text: 'Package',title: 'Video Digital Subscription'),
                SizedBox(width: 16),
                WhatsNewCard(image: 'assets/images/point-image.png',text: 'Poin',title: 'Undi-undi Hepi'),
              ],
            ),
          )
        ],
      );
    }

    Widget content() {
      return Container(
        margin: const EdgeInsets.only(top: 20),
        decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
        child: Column(
          children: [recommendedForYou(),whatsNew()],
        ),
      );
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            // buat background color gradient
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.topRight,
                stops: const [
              0.1, 0.8, // red color
              1 // yellow color
            ],
                colors: [
              redColor,
              redColor,
              yellowColor
            ])),
        child: ScrollConfiguration(
          behavior: MyBehaviour(),
          child: ListView(
            children: [header(), cardInfo(), content()],
          ),
        ),
      ),
    );
  }
}

class MyBehaviour extends ScrollBehavior { // biar gaada efek biru kalau discroll 
  @override
  Widget buildViewportChrome(
    BuildContext context,Widget child, AxisDirection axisDirection) {
    return child;
  }
}