
import 'package:flutter/material.dart';

class AllOffer extends StatefulWidget {
  const AllOffer({super.key});

  @override
  State<AllOffer> createState() => _AllOfferState();
}

class _AllOfferState extends State<AllOffer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.purple[900],
        title: const Row(
          children: [
            Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
            Text(
              ' All Product',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        
        child: Container(height: 50,
        
        ),

      //  SingleChildScrollView(
          
      //     scrollDirection: Axis.vertical,
      //     child: Column(
      //       children: [
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceAround,
      //           children: [
      //             SizedBox(
      //               width: 200,
      //               height: 250,
      //               child: const ItemPage(),
      //             ),
      //             SizedBox(
      //               width: 200,
      //               height: 250,
      //               child: const ItemPage(),
      //             ),
      //           ],
      //         ),
      //         const SizedBox(
      //           height: 20,
      //         ),
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceAround,
      //           children: [
      //             SizedBox(
      //               width: 200,
      //               height: 250,
      //               child: const ItemPage(),
      //             ),
      //             SizedBox(
      //               width: 200,
      //               height: 250,
      //               child: const ItemPage(),
      //             ),
      //           ],
      //         ),
      //       ],
      //     ),
      //   ),
      ),
    );
  }

//   Widget CategoryTile(){
//     decorat
//   }
 }
