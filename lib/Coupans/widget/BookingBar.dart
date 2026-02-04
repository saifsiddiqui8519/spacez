import 'package:flutter/material.dart';

class BookingBar extends StatelessWidget
{
    const BookingBar({super.key});

    static const Color brown = Color(0xFFBF6A3E);
    static const Color green = Color(0xFF316836);

    @override
    Widget build(BuildContext context) 
    {
        return SafeArea(
            top: false,
            child: Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                        BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, -3)
                        )
                    ]
                ),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                        Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                                color: green
                            ),
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const[
                                    Icon(Icons.settings, size: 16, color: Colors.white),
                                    SizedBox(width: 6),
                                    Text(
                                        'Book now & Unlock exclusive rewards!',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600
                                        )
                                    )
                                ]
                            )
                        ),

                        const SizedBox(height: 12),

                        Padding(
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                            child: Row(
                                children: [
                                    Expanded(
                                        child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                                Row(
                                                    children: const[
                                                        Text(
                                                            '₹19,500',
                                                            style: TextStyle(
                                                                decoration: TextDecoration.lineThrough,
                                                                color: Colors.red,
                                                                fontSize: 12
                                                            )
                                                        ),
                                                        SizedBox(width: 6),
                                                        Flexible(
                                                            child: Text(
                                                                '₹16,000 for 2 nights',
                                                                overflow: TextOverflow.ellipsis,
                                                                style: TextStyle(
                                                                    fontSize: 14,
                                                                    fontWeight: FontWeight.w700,
                                                                    color: Color(0xFF4A4D4A)
                                                                )
                                                            )
                                                        )
                                                    ]
                                                ),
                                                SizedBox(height: 4),
                                                Row(
                                                    children: const[
                                                        Flexible(
                                                            child: Text(
                                                                '24 Apr - 26 Apr | 8 guests',
                                                                overflow: TextOverflow.ellipsis,
                                                                style: TextStyle(
                                                                    fontSize: 13,
                                                                    color: Colors.grey
                                                                )
                                                            )
                                                        ),
                                                        SizedBox(width: 4),
                                                        Icon(Icons.edit, size: 14, color: Colors.grey)
                                                    ]
                                                )
                                            ]
                                        )
                                    ),

                                    const SizedBox(width: 12),

                                    SizedBox(
                                        height: 46,
                                        child: ElevatedButton(
                                            onPressed: ()
                                            {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                    const SnackBar(content: Text('Action successful'))
                                                );
                                            },
                                            style: ElevatedButton.styleFrom(
                                                backgroundColor: brown,
                                                elevation: 0,
                                                padding: const EdgeInsets.symmetric(horizontal: 22),
                                                shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(8)
                                                )
                                            ),
                                            child: const Text(
                                                'Reserve',
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.white
                                                )
                                            )
                                        )
                                    )
                                ]
                            )
                        )
                    ]
                )
            )
        );
    }
}
