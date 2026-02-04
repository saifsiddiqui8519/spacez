import 'package:flutter/material.dart';
class CouponCard extends StatelessWidget {
  const CouponCard({super.key});

  static const Color primaryBrown = Color(0xFFC16B3E);
  static const Color textBrown = Color(0xFF874B2C);
  static const Color textGrey = Color(0xFF7D817D);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: Color(0xFFFDF9F7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 70,
            decoration: BoxDecoration(
              color: primaryBrown,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
            child: Center(
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  '₹6,900',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'LONGSTAY',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF4B4E4B)
                        ),
                      ),
                      Row(
                        children: const [
                          Icon(Icons.local_offer_outlined, size: 16,
                          color: primaryBrown,),
                          SizedBox(width: 4),
                          Text(
                            'Apply',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: textBrown
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
                    style: TextStyle(
                      fontSize: 13,
                      color: textGrey,
                      height: 1.4,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Read more',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: textGrey
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
