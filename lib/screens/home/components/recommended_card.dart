import 'package:flutter/material.dart';

import '../../../themes.dart';
class RecommendedCard extends StatelessWidget {
  const RecommendedCard({
    super.key, required this.title, required this.time, required this.price,
  });

  final String title;
  final String time;
  final String price; 
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20,bottom: 28),
      width: 284,
      height: 131,
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
        boxShadow: [
          BoxShadow(
            color: greyColor,
            offset: const Offset(0,1),
            blurRadius: 1
          )
        ]
      ),
      child: Stack(
        children: [
          ClipPath(
            clipper: BackgroundClipper(),
            child: Container(
              padding: const EdgeInsets.only(left: 11,top: 7),
              height: 28,
              width: 90,
              decoration: BoxDecoration(
                color: bluePurpleColor,
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(14))
              ),
              child: Text('Buy it again',style: mediumText9.copyWith(color: whiteColor,letterSpacing: 0.2),),
            ),
          ),
          Positioned(// kayak buat positioning nya di child Stack
            top: 35,
            left: 22,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,style: mediumText12.copyWith(color: primaryTextColor,letterSpacing: 0.3),),
                const SizedBox(height: 8),
                Text(time,style: mediumText15.copyWith(color: primaryTextColor),),
                const SizedBox(height: 15),
                Text(price,style: boldText14.copyWith(color: redColor),)
              ],
            ),
          ),
          Positioned(
            right: 7,
            top: 7,
            child: Image.asset('assets/icons/Icon-box-play.png',width: 45,)
            )
        ],
      ),
    );
  }
}

class BackgroundClipper extends CustomClipper<Path>{ // buat lengkungan custom yang buy it again
  @override
  Path getClip(Size size) {
    // TODO: implement getClip
    var path = Path();
    path.lineTo(0, size.height); // titik x,y
    path.lineTo(size.width - 20, size.height);
    path.quadraticBezierTo(size.width - 10, size.height, size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }

}