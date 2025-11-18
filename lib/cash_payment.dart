import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'welcome.dart';

class CashPayment extends StatelessWidget {
  const CashPayment({
    Key? key,
    required this.court,
    required this.grandTotal,
    required this.duration,
    required this.date
    }) : super(key: key);

  final Map<String, dynamic> court;
  final DateTime date;
  final String? duration;
  final int grandTotal;

  String formatDate(DateTime date) {
    final DateFormat formatter = DateFormat('dd-MMM-yy');
    return formatter.format(date);
  }

  String formatRupiah(int amount) {
  NumberFormat rupiah = NumberFormat.currency(
    locale: 'id', 
    symbol: 'Rp ', 
    decimalDigits: 0
  );

  return rupiah.format(
    amount
  );
}

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(left: 20,  right: 20),
              child: Column(
                children: [
                  Padding(padding: EdgeInsets.only(top:100,)),
                  Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[200]
                ),
                child: Center(
                  child: Image.asset("assets/icons/ceklis.png", height: 50, width: 50,)
                )
              ),
              SizedBox(height: 20),
              Text("Booking Successful", style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black
              )),
              SizedBox(height: 10),
              Text("Your court has been reserved successfully", style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600]
              )),
              SizedBox(height: 20,),
              Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[200],
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 6,
                      offset: Offset(0, 3)
                    )
                  ]
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Booking Details", style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black
                      )),
                      SizedBox(height: 10),
                      Row(
                        children:[
                          Expanded(
                            child: Row(
                              children: [
                                Text("Court Name", style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  color: Colors.grey[600]
                                )
                                ),
                              ],
                            )
                          ),
                          Text(court['title'], style: GoogleFonts.poppins(
                            fontSize: 15, 
                            fontWeight: FontWeight.w600,
                            color: Colors.black),)
                        ]
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Text("Date", style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  color: Colors.grey[600]
                                )
                                )
                              ],
                            )
                            ),
                            Text('${formatDate(date)}', style: GoogleFonts.poppins(
                              fontSize: 15, 
                              fontWeight: FontWeight.w600, 
                              color: Colors.black,)
                            )

                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Text("Duration", style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  color: Colors.grey[600]
                                )
                                )
                              ],
                            )
                            ),
                            Text(duration ?? court['duration']?.toString() ?? '-', style: GoogleFonts.poppins(
                              fontSize: 15, 
                              fontWeight: FontWeight.w600, 
                              color: Colors.black,)
                            )
                        ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Text("Payment Method", style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    color: Colors.grey[600]
                                  )
                                  )
                                ],
                              )
                              ),
                              Text("Cash Payment", style: GoogleFonts.poppins(
                                fontSize: 15, 
                                fontWeight: FontWeight.w600, 
                                color: Colors.black,)
                              )
                          ],
                          ),
                          SizedBox(height: 10),
                          Divider(color: Colors.black, thickness: 2.0,),
                          SizedBox(height: 13),
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Text("Total Price", style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black
                                    )
                                    )
                                  ],
                                )
                                ),
                                Text('${formatRupiah(grandTotal)}', style: GoogleFonts.poppins(
                                  fontSize: 18, 
                                  fontWeight: FontWeight.w600, 
                                  color: Colors.black,)
                                )
                            ],
                          )

                      
                    ],
                    
                  )
                )
              ),
              SizedBox(height: 10),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Color(0xff2E2E2E)
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                    Text("Download Receipt", style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    )),
                    SizedBox(width: 8),
                    Image.asset("assets/icons/safe2.png", height: 20, width: 20,)
                    ] 
                      
                  ),
                )
              ),
              SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Welcome()));
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.grey[200]
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:[
                      Image.asset("assets/icons/home.png", height: 20, width: 20,),
                      SizedBox(width: 8),
                      Text("Back to Home", style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black
                      )),
                      ] 
                        
                    ),
                  )
                ),
              )
                ],)
              
          )
      )
    );
  }
}