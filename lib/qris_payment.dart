import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class QrisPayment extends StatelessWidget {
  const QrisPayment({
    super.key, 
    required this.grandTotal});

  final int grandTotal;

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
    return Scaffold(
      appBar: AppBar(
        title: Text("QRIS Payment", style: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black
        )),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(
          color: Colors.black
        )
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: Column(
            children: [
              Padding(padding: EdgeInsets.only(top:20,)),
              Text("Payment Amount", style: GoogleFonts.poppins(
                fontSize: 20, 
                fontWeight: FontWeight.bold,
                color: Colors.black),
                ),
                SizedBox(height: 8),
                Text('${formatRupiah(grandTotal)}', style: GoogleFonts.poppins(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 20),
                    height: 300,
                    width: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey[200]
                    ),
                      child: Center(
                        child: Image.asset("assets/icons/barcode.png", height: 230, width: 230,)
                      )
                  ),
                  SizedBox(height: 5),
                  Text("Scan to pay", style: GoogleFonts.poppins(
                    fontSize: 20, 
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
                    ),
                    SizedBox(height: 3),
                    Text("Point your camera at the QR code", style: GoogleFonts.poppins(
                      fontSize: 14, 
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[600]),
                      ),
                      Padding(
                      padding: EdgeInsets.symmetric(horizontal: 60, vertical: 12),
                      child: Text("Open your mobile banking or e-wallet app and scan the QR code above to complete your payment", 
                        style: GoogleFonts.poppins(
                        fontSize: 14, 
                        fontWeight: FontWeight.w400,
                        color: Colors.grey[600]),
                        textAlign: TextAlign.center
                        ),
                      ),
                      Container(
                        height: 50,
                        width: 370,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.black
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:[
                            Image.asset("assets/icons/ceklis2.png", height: 20, width: 20,),
                            SizedBox(width: 8),
                            Text("I Have Paid", style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white
                            )),
                      ] 
                        
                    ),
                  )
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/icons/share.png", height: 15, width: 15),
                    SizedBox(width: 8),
                    Text("Share", style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[600]
                    )),
                    SizedBox(width: 15),
                    Image.asset("assets/icons/safe1.png", height: 15, width: 15),
                    SizedBox(width: 8),
                    Text("save", style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[600]
                    ))
                  ],)
                      
                        
            ]
          )
        )
      ),
    );
  }
}