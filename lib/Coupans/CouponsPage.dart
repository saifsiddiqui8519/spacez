import 'package:flutter/material.dart';
import 'package:spacez/Coupans/widget/BookingBar.dart';
import 'package:spacez/Coupans/widget/CouponCard.dart';

class CouponsScreen extends StatelessWidget {
  const CouponsScreen({super.key});

  static const Color primaryBrown = Color(0xFFC16B3E);
  static const Color bgColor = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFF4B4E4B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          leadingWidth: 120,
          leading: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Image.asset(
                'assets/logo/logo.png',
                height: 32,
                fit: BoxFit.contain,
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.menu, color: primaryBrown),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Action successful')),
                );
              },
            )
          ],
        ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_back,
                    size: 22,
                    color: textGrey,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Back pressed')),
                    );
                  },
                ),
                SizedBox(width: 12),
                Text(
                  'Coupons',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: textGrey
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                CouponCard(),
                SizedBox(height: 12),
                CouponCard(),
                SizedBox(height: 24),
                  Text(
                    'Payment offers',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: textGrey
                    ),
                ),
                SizedBox(height: 12),
                CouponCard(),
                SizedBox(height: 12),
                CouponCard(),
                SizedBox(height: 55),
              ],
            ),
          ),

          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: BookingBar(),
          ),
        ],
      ),
    );
  }
}

