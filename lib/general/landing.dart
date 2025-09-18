import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:ticketing_app/public/home.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 40,
            vertical: 20
          ),
          
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
          
            children: [
              Container(
                height: 370,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/welcome.png"),
                  )
                ),
              ),
          
              SizedBox(height: 50),
          
              Container(
                height: 300,
                width: double.infinity,
                padding: EdgeInsets.all(23),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30)
                ),

                child: Column(
                  children: [
                    Text(
                      "Ticketing App",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 26,
                        fontWeight: FontWeight.bold
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Membantu anda untuk managemen pembelian Tiket agar lebih efisien",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: Colors.grey[600]
                      ),
                    ),

                    SizedBox(height: 30),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromRGBO(37, 99, 235, 1), 
                        minimumSize: Size(double.infinity, 60),
                      ),
                      child: Text(
                        "Get Started",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                      onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomePage()
                          )
                        );
                      },
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}