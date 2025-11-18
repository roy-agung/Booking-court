import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'cash_payment.dart';
import 'qris_payment.dart';

class Payment extends StatelessWidget {
  const Payment({
    Key? key,
    required this.court,
    required this.grandTotal,
    required this.duration,
    required this.date
  });

  final Map<String, dynamic> court;
  final DateTime date;
  final String? duration;
  final int grandTotal;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Payment Method", style: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black
        )),
        
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Text("Choose Payment", style: GoogleFonts.poppins(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Colors.black
            )),
            SizedBox(height: 6),
            Text("Select your preferred payment method", style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600]
            )),

            SizedBox(height: 35),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => CashPayment(
                  court: court,
                  grandTotal: grandTotal,
                  duration: duration,
                  date: date

                )));
              },
              child: Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    )
                  ]
                ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    child: Column(
                      
                      children: [
                        Row (
                          children: [
                              Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey[300],
                                ),
                    
                              child: Center(
                                child: Image.asset("assets/icons/uang.png", height: 20, width: 20,),
                              ),
                              ),
                                SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Pay On Location", style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black
                                    ),),
                                    Text("Cash Payment", style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.w400
                                    ))
                    
                                  ],
                                )
                            ]
                        ),
                        SizedBox(height: 5),
                        Divider(),
                        SizedBox(height: 5,),
                        Text("Pay with cash when you arrive at the location", style: GoogleFonts.poppins(
                          fontSize: 14, 
                          color: Colors.grey[600], 
                          fontWeight: FontWeight.w400),)
                      ]
                    ),
                  )
              ),
            ),

            SizedBox(height: 8),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => QrisPayment(
                  grandTotal: grandTotal,
                )));
              },
              child: Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    )
                  ]
                ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    child: Column(
                      
                      children: [
                        Row (
                          children: [
                              Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey[300],
                                ),
                    
                              child: Center(
                                child: Image.asset("assets/icons/QR.png", height: 25, width: 25,),
                              ),
                              ),
                                SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Pay Via Qris", style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black
                                    ),),
                                    Text("Digital Payment", style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.w400
                                    ))
                    
                                  ],
                                )
                            ]
                        ),
                        SizedBox(height: 5),
                        Divider(),
                        SizedBox(height: 5,),
                        Text("Scan QR code to pay instantly with your e- wallet", style: GoogleFonts.poppins(
                          fontSize: 14, 
                          color: Colors.grey[600], 
                          fontWeight: FontWeight.w400),)
                      ]
                    ),
                  )
              ),
            ),

            SizedBox(height: 20),
          Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 6,
                  offset: Offset(0, 3), 
                )
              ]
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                    Expanded(
                      child: Row(
                        children: [
                      Image.asset("assets/icons/info.png", width: 25, height: 25),
                      SizedBox(width: 6),
                      Text("Booking Policy", style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.black
                      ))
                        ],
                      )
                    ),
                    ],
                  ),
                SizedBox(height: 6),
                Padding(
                  padding: EdgeInsets.only(left: 31),
                  child: Text("Your payment method can’t be changed after completing the order",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black
                  )),
                ),
                ],

              )
            )

          ),
          ],
        ),
      )
    );
  }
}