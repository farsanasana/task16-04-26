import 'package:flutter/material.dart';
import 'package:barcode_widget/barcode_widget.dart';
import 'package:get/get.dart';
import 'package:newapp/screens/home_screen.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            const SizedBox(height: 20),

        
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Get.back(),
                ),
              ],
            ),

            const SizedBox(height: 10),

    
            const CircleAvatar(
              radius: 35,
              backgroundColor: Color(0xFFE8F5E9),
              child: Icon(Icons.check, color: Colors.green, size: 40),
            ),

            const SizedBox(height: 10),

            const Text(
              "Booking Successful",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const Text("For Avengers"),

            const SizedBox(height: 20),


            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                  )
                ],
              ),
              child: Column(
                children: [

                  Container(
                    height: 180,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(25)),
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.blue],
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(25)),
                            child: Image.network(
                              "https://i.imgur.com/8Km9tLL.jpg",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        /// Overlay
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(25)),
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withOpacity(0.2),
                                Colors.black.withOpacity(0.6)
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),

                        /// Movie Title
                        const Positioned(
                          bottom: 10,
                          left: 15,
                          right: 15,
                          child: Text(
                            "Doctor Strange\nin the Multiverse of Madness",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(15),
                    color: Colors.white,
                    child: Column(
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text("Date: April 23"),
                            Text("Time: 6 p.m."),
                          ],
                        ),

                        const SizedBox(height: 5),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text("Row: 2"),
                            Text("Seats: 9, 10"),
                          ],
                        ),
                      ],
                    ),
                  ),

               
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      circleCut(),
                      circleCut(),
                    ],
                  ),

              
                  Container(
                    padding: const EdgeInsets.all(15),
                    color: Colors.white,
                    child: BarcodeWidget(
                      barcode: Barcode.code128(),
                      data:
                          "MOVIE-${DateTime.now().millisecondsSinceEpoch}",
                      width: double.infinity,
                      height: 70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: () {
               Get.to(() => HomeScreen());  // ✅ better
              },
              child: const Text("Back to Home"),
            ),
          ],
        ),
      ),
    );
  }

 
  Widget circleCut() {
    return Container(
      width: 30,
      height: 30,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}