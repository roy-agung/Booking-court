import "package:flutter/material.dart";
import 'package:google_fonts/google_fonts.dart';
import 'list_book.dart';
class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding( padding: EdgeInsets.symmetric(
        horizontal: 30),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.png")
              ),
            ),
          ),

          SizedBox(height: 20),
          Container(
            height: 250,
            width: double.infinity,
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Text("BOOKING COURT",style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2E2E2E)
                )),
                Text("Easily and quickly book sports courts at your convenience. Choose from a variety of courts, select your preferred duration, and confirm your booking seamlessly.", 
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Color(0xff2E2E2E)
                ), textAlign: TextAlign.center
                ),
                SizedBox(height:10),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                      MaterialPageRoute(builder: (context) => ListBook()),
                    );
                  },
                  child: Container(
                    height: 50, 
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0xff2E2E2E),
                    ),
                    child: Center(
                      child: Text("Get Started", 
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold
                      )),
                      
                    )
                  ),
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