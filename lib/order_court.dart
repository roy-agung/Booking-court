import 'package:flutter/material.dart'; 
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import "payment.dart";

class OrderCourt extends StatelessWidget {
  final Map<String, dynamic> court;
  final int total;
  final String? duration;
  final double serviceFeePercentage = 0.10;
  final DateTime date = DateTime.now(); // Tambahkan ini di bawah properti lainnya
  OrderCourt({
    Key? key,     
    required this.court, 
    required this.total, 
    required this.duration,
    }): super(key: key);
  
  //getter untuk mendapatkan nilai service fee
  int get serviceFee {
    return(total * serviceFeePercentage).round();
  }

  // getter untuk mendapatkan grand total
  int get grandTotal {
    return total + serviceFee;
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

// Contoh penggunaan date dalam method build
  String formatDate(DateTime date) {
    final DateFormat formatter = DateFormat('dd-MMM-yy');
    return formatter.format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Order Summary", style: GoogleFonts.poppins(
          fontWeight: FontWeight.bold, 
          color: Colors.black)
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(
            color: Colors.black
          )
      ),
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          Container(
            height: 370,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[200],
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6,
                  offset: Offset(0, 3))
              ],
            ),
            child: Padding(padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(court['title'], style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black
                  )),
                  SizedBox(height: 8),
                  
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.black, size: 25),
                      SizedBox(width: 6),
                      Text(
                        "Jalan Cibalok, Blok 31b", style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey[600]
                        )
                      )
                    ]
                  ),
                  SizedBox(height: 18),

                  //DATE
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Image.asset("assets/icons/date.png", width: 25, height: 25),
                            SizedBox(width: 6),
                            Text("Date", style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black)
                            ),
                          ]
                        )
                      ),
                      Text('${formatDate(date)}', style: GoogleFonts.poppins(
                        fontSize: 16, 
                        fontWeight: FontWeight.bold, 
                        color: Colors.black,)
                      )
                    ],
                  ),
                  Divider(),

                  SizedBox(height: 8),

                  // DURATION
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Image.asset("assets/icons/jam.png", width: 25, height: 25),
                            SizedBox(width: 6), 
                            Text('Duration', style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black
                            ))
                          ]
                        )
                      ),
                      // Use the duration passed via constructor; fallback to court map or dash
                      Text(duration ?? court['duration']?.toString() ?? '-', style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black
                      ))
                    ]
                  ),

                  Divider(),

                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Image.asset("assets/icons/bill.png", width: 25, height: 25),
                            SizedBox(width: 6),
                            Text("Price Per Hour", style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black
                            ))
                          ]
                        )
                      ),
                        Text(court['price'].toString(), style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black
                        ))
                    ],
                  ),

                  SizedBox(height: 40),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            SizedBox(width: 6),
                            Text("Subtotal", style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            )),
                              SizedBox(width: 6),
                              Text(duration ?? court['duration']?.toString() ?? '-' , style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,  
                                color: Colors.black
                              ))
                          ]
                        )
                      ),
                        Text(court['price'].toString(), style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Colors.black
                        ))
                    ],
                    ),

                    
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              SizedBox(width: 6),
                              Text("Service Fee", style: GoogleFonts.poppins(
                                fontSize: 15, 
                                fontWeight: FontWeight.w400,
                                color: Colors.black
                              )),
                            ]
                          ),
                        ),
                        Text(formatRupiah(serviceFee), style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Colors.black
                        ))
                      ],
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              SizedBox(width: 6),
                              Text("Total", style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.black
                              )),
                            ]
                          ),
                        ),
                        Text('${formatRupiah(grandTotal)}', style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black
                        )
                        ),
                      ],
                        )



                ],
              ),
            )
          ),
          

          SizedBox(height: 20),
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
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
                  child: Text("Free cancellation up to 5 hours before your booking time. Equipment rental available on- site.",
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

          SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Payment(
                court:court,
                grandTotal: grandTotal,
                duration: duration ,
                date: date
              )));
            },
            child: Container(
              height: 55,
              width: 400,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
            
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Choose Payment Method", style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white
                  )),
                  SizedBox(width: 6),
                  Image.asset("assets/icons/next.png", width: 20, height: 20)
                  ]
                ),
              )
            ),
          )
        ]
      ),
      ),



    );
  }
}